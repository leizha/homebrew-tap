# Homebrew tap for Beanview

[Beanview](https://github.com/leizha/beanview) is a native macOS app for browsing local photos and videos.

## Install

Use macOS 14 or newer with Swift 6 or newer. If you need the Command Line Tools, run `xcode-select --install`. Check your compiler with `swift --version`.

```sh
brew install leizha/tap/beanview leizha/tap/beanview-app
```

Homebrew downloads the tagged source, verifies its SHA-256 checksum, installs FFmpeg and compiles the app locally. No Apple Developer account is required. Run `beanview` without a path to open the last folder selected in the app.

Open **Beanview** from Applications or run `beanview ~/Pictures`. The formula builds the app. The companion cask adds a link at `/Applications/Beanview.app` that follows upgrades. It leaves any existing app at that path untouched.

If you already installed the formula, add just the Applications link with a current version of Homebrew.

```sh
brew install --cask leizha/tap/beanview-app
```

## Update or uninstall

Update with `brew upgrade beanview`. To uninstall, remove the cask first, then the formula if it is still installed.

```sh
brew uninstall --cask beanview-app
brew list --formula beanview >/dev/null 2>&1 && brew uninstall beanview
```

Uninstalling leaves the preview cache in `~/Library/Caches/Beanview`. If you previously created a manual link in `~/Applications`, remove that link separately.

Beanview is distributed under [GPL-3.0-only](https://github.com/leizha/beanview/blob/main/LICENSE).
