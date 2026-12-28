# KakoCloud Homebrew Tap

Official Homebrew cask repository for [KakoCloud](https://kakocloud.pro) on macOS (Apple Silicon).

## Install

```sh
brew install --cask kakocloud/tap/kakocloud && xattr -cr /Applications/KakoCloud.app
```

If macOS blocks the first launch because the build is not notarized:

```sh
xattr -cr /Applications/KakoCloud.app
```

Or open **系统设置 → 隐私与安全性 → 底部「仍要打开」** (System Settings → Privacy & Security → Open Anyway). You can jump directly to Privacy & Security from Terminal with:

```sh
open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension"
```

## Upgrade / Uninstall

```sh
brew upgrade --cask kakocloud/tap/kakocloud
brew uninstall --cask kakocloud
```

## Current Release

- Version: `0.1.21`
- Download: https://updates.kakox.net/releases/macos/0.1.21/4654904d72d0777bde476eea190fc4fdca8ea937f692cbff899df8b21996d16d/KakoCloud-macos-arm64-0.1.21.dmg
- SHA-256: `4654904d72d0777bde476eea190fc4fdca8ea937f692cbff899df8b21996d16d`
