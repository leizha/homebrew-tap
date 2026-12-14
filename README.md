# Homebrew tap for Beanview

[Beanview](https://github.com/leizha/beanview) is a native macOS app for browsing local photos and videos.

## Install

Use macOS 14 or newer with Swift 6 or newer. If you need the Command Line Tools, run `xcode-select --install`. Check your compiler with `swift --version`.

```sh
brew install leizha/tap/beanview
beanview ~/Pictures
```

Homebrew downloads the tagged source, verifies its SHA-256 checksum, installs FFmpeg and compiles the app locally. No Apple Developer account is required. Run `beanview` without a path to open the last folder selected in the app.

## Optional Finder shortcut

```sh
mkdir -p ~/Applications
ln -s "$(brew --prefix beanview)/libexec/Beanview.app" ~/Applications/Beanview.app
```

## Maintenance

Run `brew upgrade beanview` to update or `brew uninstall beanview` to uninstall. If you added the Finder shortcut, remove the link after uninstalling. Uninstalling leaves your preview cache in `~/Library/Caches/Beanview`.

Beanview is distributed under [GPL-3.0-only](https://github.com/leizha/beanview/blob/main/LICENSE).
