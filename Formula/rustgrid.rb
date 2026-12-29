class Rustgrid < Formula
  desc "Navicat-style SQL, Redis and MongoDB GUI built in Rust"
  homepage "https://rustgrid.dev/"
  version "0.1.32"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.32/RustGrid-0.1.32-macos-arm64.tar.gz"
      sha256 "b522fd04e9c669595b2ff6ef43f9675e424f4d6799f677bea624cbf7d7e30935"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.32/RustGrid-0.1.32-macos-x64.tar.gz"
      sha256 "c55034643c865d8dab9e5a0d00d00eea6eaaf394bf3bf6d22cfe277132c4686b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.32/RustGrid-0.1.32-linux-arm64.tar.gz"
      sha256 "6969ab3afa534f611bfdce83fbfb297ede9f739358cb04f4453d4e77870b3b83"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.32/RustGrid-0.1.32-linux-x64.tar.gz"
      sha256 "85e16701eec8010954988859fca74a2492ca0afbfa5d8ef040382eca5505b3b4"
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
