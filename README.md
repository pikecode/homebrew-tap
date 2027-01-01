# homebrew-tap

Official Homebrew tap for `pikecode` macOS apps.

## Available Casks

| Cask | App | Description |
| --- | --- | --- |
| `lumishot` | [LumiShot](https://github.com/pikecode/LumiShot) | Free, open-source, 100% offline macOS screenshot, annotation, OCR, and recording tool |
| `lumibar` | [LumiBar](https://github.com/pikecode/LumiBar) | Native macOS menu bar icon manager and notch-adaptive floating bar |
| `lumisnap` | [LumiSnap](https://github.com/pikecode/LumiSnap) | Window snapping and workspace layouts for macOS 14+ |

## Installation

```bash
brew tap pikecode/tap
brew trust pikecode/tap

# Install
brew install --cask pikecode/tap/lumisnap
brew install --cask --no-quarantine pikecode/tap/lumishot
brew install --cask --no-quarantine pikecode/tap/lumibar
```

> Note: `--no-quarantine` skips macOS Gatekeeper quarantine for free, ad-hoc signed open-source builds.

## Upgrade

```bash
brew update
brew upgrade --cask pikecode/tap/lumisnap
brew upgrade --cask --no-quarantine pikecode/tap/lumishot
brew upgrade --cask --no-quarantine pikecode/tap/lumibar
```
