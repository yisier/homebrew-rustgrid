class Rustgrid < Formula
  desc "Navicat-style SQL, Redis and MongoDB GUI built in Rust"
  homepage "https://rustgrid.dev/"
  version "0.1.33"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.33/RustGrid-0.1.33-macos-arm64.tar.gz"
      sha256 "445e4e55b4b50d6527179e90902d220be5c6ee550f0d0599c9b7daf6322470af"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.33/RustGrid-0.1.33-macos-x64.tar.gz"
      sha256 "ff403a9e00111e58aeece5ed36df0c3c64606d88da11ab816858aecf4fd9ae10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.33/RustGrid-0.1.33-linux-arm64.tar.gz"
      sha256 "43543fd4b17f175d016c96c2bca031968a6843df3fb79e0ad20d54aed3c70cce"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.33/RustGrid-0.1.33-linux-x64.tar.gz"
      sha256 "c7982ad344344ffc02595f177ae62c0006ce4cff315071bc957a0ced1c1ec2e2"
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
