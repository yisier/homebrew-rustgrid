class Rustgrid < Formula
  desc "Navicat-style SQL, Redis and MongoDB GUI built in Rust"
  homepage "https://rustgrid.dev/"
  version "0.1.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.31/RustGrid-0.1.31-macos-arm64.tar.gz"
      sha256 "12981b1cd4445f362d2b88c8e564688804b0d645752bf7b3c347da4eb67b3661"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.31/RustGrid-0.1.31-macos-x64.tar.gz"
      sha256 "063b06ca6438b1b714d0d7a14e3bba7213e9b3e1096e21e24767e108124ad421"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.31/RustGrid-0.1.31-linux-arm64.tar.gz"
      sha256 "6f4da1a30bd0d7819ebfc762c95907ef9c7db7e02527e80044265d64fa061531"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.1.31/RustGrid-0.1.31-linux-x64.tar.gz"
      sha256 "8dcc72b63bf5ff2af8838918d688434c93f32cc18d76fdfaace2d8af057ee240"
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
