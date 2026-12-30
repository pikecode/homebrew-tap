# pikecode/homebrew-tap

Official Homebrew Tap for **pikecode** macOS apps (the **Lumi** open-source productivity suite).

## Available Casks

| Cask | App | Description | Repository |
| --- | --- | --- | --- |
| `lumishot` | **LumiShot** | 100% offline macOS screenshot, annotation, beautify, pin, OCR & recording tool | [pikecode/LumiShot](https://github.com/pikecode/LumiShot) |
| `lumibar` | **LumiBar** | Native macOS menu bar icon manager and notch-adaptive floating bar | [pikecode/LumiBar](https://github.com/pikecode/LumiBar) |

## Install

```bash
# LumiShot
brew install --cask --no-quarantine pikecode/tap/lumishot

# LumiBar
brew install --cask --no-quarantine pikecode/tap/lumibar
```

Or tap first, then install:

```bash
brew tap pikecode/tap
brew install --cask --no-quarantine lumishot
brew install --cask --no-quarantine lumibar
```

## Upgrade

```bash
brew update
brew upgrade --cask --no-quarantine pikecode/tap/lumishot
brew upgrade --cask --no-quarantine pikecode/tap/lumibar
```

## Why `--cask --no-quarantine pikecode/tap/...`?

- **`--cask`**: Installs macOS GUI `.app` bundles into `/Applications` (rather than CLI formulae).
- **`--no-quarantine`**: These free, open-source apps are ad-hoc signed without paid Apple Developer notarization. Adding `--no-quarantine` skips the macOS Gatekeeper quarantine flag so the apps launch directly without a false "damaged / unverified developer" prompt.
- **`pikecode/tap/`**: Points Homebrew to this third-party tap (`github.com/pikecode/homebrew-tap`) instead of the default `homebrew/cask` registry.

## First-Launch Permissions

On first launch, grant **Screen & System Audio Recording** permission in **System Settings → Privacy & Security** when prompted.
