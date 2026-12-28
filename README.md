# RustGrid Homebrew tap

[Homebrew](https://brew.sh/) tap for [RustGrid](https://github.com/yisier/rustgrid), a
Navicat-style SQL, Redis and MongoDB GUI built in Rust.

## Install

```bash
brew install yisier/rustgrid/rustgrid
```

Or tap first and then install:

```bash
brew tap yisier/rustgrid
brew install rustgrid
```

Upgrade with `brew upgrade rustgrid`.

On macOS the formula installs `RustGrid.app` into Homebrew's prefix and puts a `rustgrid`
launcher on your `PATH`. Start the app with `rustgrid` or open the bundle directly:

```bash
open "$(brew --prefix)/opt/rustgrid/RustGrid.app"
```

On Linux (x64 and arm64) it installs the standalone `rustgrid` binary.

## Maintenance

`Formula/rustgrid.rb` is regenerated from the latest [RustGrid release](https://github.com/yisier/rustgrid/releases)
by the **Update manifest** workflow, which runs hourly and can be dispatched manually.
