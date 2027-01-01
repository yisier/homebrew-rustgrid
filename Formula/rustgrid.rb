class Rustgrid < Formula
  desc "Navicat-style SQL, Redis and MongoDB GUI built in Rust"
  homepage "https://rustgrid.dev/"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.2.1/RustGrid-0.2.1-macos-arm64.tar.gz"
      sha256 "96218138a351fd4b77f41bba505cc92a08ef7b7551f6b238869abdc3fd1aa956"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.2.1/RustGrid-0.2.1-macos-x64.tar.gz"
      sha256 "fa22eb754ea659bb5ead1d5664638b6e23b9a436a7ebc6115d5eeeeeded3b3a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yisier/rustgrid/releases/download/v0.2.1/RustGrid-0.2.1-linux-arm64.tar.gz"
      sha256 "5ee5b373b9309c9b7ed69d5233b269fa05c304ed48585fffbae8ea524132d793"
    end

    on_intel do
      url "https://github.com/yisier/rustgrid/releases/download/v0.2.1/RustGrid-0.2.1-linux-x64.tar.gz"
      sha256 "c196841c4032b3e6500dce66d5cb490d3f3296a93cef7a272c220887d97e629f"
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
