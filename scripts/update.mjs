#!/usr/bin/env node
// Refresh Formula/rustgrid.rb from the latest GitHub release of yisier/rustgrid.
//
// The workflow's GITHUB_TOKEN cannot write to another repository, so this tap polls the
// release instead of being pushed to by the main repository. Run by hand (or dispatched by
// the main release workflow when a DISTRIBUTION_TOKEN secret is configured) to skip the wait.

import { createHash } from "node:crypto";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname } from "node:path";

const REPO = "yisier/rustgrid";
const FORMULA = "Formula/rustgrid.rb";
const API = `https://api.github.com/repos/${REPO}`;

function headers() {
  const result = {
    Accept: "application/vnd.github+json",
    "User-Agent": "rustgrid-homebrew-tap",
    "X-GitHub-Api-Version": "2022-11-28",
  };
  if (process.env.GITHUB_TOKEN) result.Authorization = `Bearer ${process.env.GITHUB_TOKEN}`;
  return result;
}

async function sha256(url) {
  const response = await fetch(url, {
    headers: { "User-Agent": "rustgrid-homebrew-tap" },
    redirect: "follow",
  });
  if (!response.ok) throw new Error(`GET ${url} -> HTTP ${response.status}`);
  const hash = createHash("sha256");
  for await (const chunk of response.body) hash.update(chunk);
  return hash.digest("hex");
}

async function digestOf(asset) {
  if (typeof asset.digest === "string" && asset.digest.startsWith("sha256:")) {
    return asset.digest.slice("sha256:".length);
  }
  return sha256(asset.browser_download_url);
}

function url(version, suffix) {
  return `https://github.com/yisier/rustgrid/releases/download/v${version}/RustGrid-${version}-${suffix}`;
}

function render(version, hashes) {
  return `class Rustgrid < Formula
  desc "Navicat-style SQL, Redis and MongoDB GUI built in Rust"
  homepage "https://rustgrid.dev/"
  version "${version}"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "${url(version, "macos-arm64.tar.gz")}"
      sha256 "${hashes["macos-arm64.tar.gz"]}"
    end

    on_intel do
      url "${url(version, "macos-x64.tar.gz")}"
      sha256 "${hashes["macos-x64.tar.gz"]}"
    end
  end

  on_linux do
    on_arm do
      url "${url(version, "linux-arm64.tar.gz")}"
      sha256 "${hashes["linux-arm64.tar.gz"]}"
    end

    on_intel do
      url "${url(version, "linux-x64.tar.gz")}"
      sha256 "${hashes["linux-x64.tar.gz"]}"
    end
  end

  def install
    if OS.mac?
      prefix.install "RustGrid.app"
      (bin/"rustgrid").write <<~SH
        #!/bin/sh
        exec "#{opt_prefix}/RustGrid.app/Contents/MacOS/RustGrid" "$@"
      SH
      (bin/"rustgrid").chmod 0755
    else
      bin.install "RustGrid" => "rustgrid"
    end
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      RustGrid.app is installed in Homebrew's prefix. Launch it with:
        rustgrid
      or open the app bundle directly:
        open "#{opt_prefix}/RustGrid.app"
    EOS
  end
end
`;
}

async function main() {
  const response = await fetch(`${API}/releases/latest`, { headers: headers() });
  if (!response.ok) throw new Error(`GET ${API}/releases/latest -> HTTP ${response.status}`);
  const release = await response.json();
  if (release.draft || release.prerelease) {
    throw new Error(`Latest release ${release.tag_name} is a draft or prerelease`);
  }
  const version = String(release.tag_name || "").replace(/^v/, "");
  if (!/^\d+(?:\.\d+)+$/.test(version)) {
    throw new Error(`Unexpected release tag: ${release.tag_name}`);
  }

  const assets = new Map(release.assets.map((asset) => [asset.name, asset]));
  const hashes = {};
  for (const suffix of ["macos-arm64.tar.gz", "macos-x64.tar.gz", "linux-arm64.tar.gz", "linux-x64.tar.gz"]) {
    const name = `RustGrid-${version}-${suffix}`;
    const asset = assets.get(name);
    if (!asset) throw new Error(`Release ${release.tag_name} has no ${name} asset`);
    hashes[suffix] = await digestOf(asset);
  }

  const next = render(version, hashes);
  let current = "";
  try {
    current = readFileSync(FORMULA, "utf8");
  } catch {
    // First run: the formula does not exist yet.
  }
  if (current === next) {
    console.log(`${FORMULA} is already at ${version}`);
    return;
  }
  mkdirSync(dirname(FORMULA), { recursive: true });
  writeFileSync(FORMULA, next);
  console.log(`Updated ${FORMULA} to ${version}`);
}

main().catch((error) => {
  console.error(error.message || error);
  process.exitCode = 1;
});
