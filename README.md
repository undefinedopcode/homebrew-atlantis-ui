# homebrew-atlantis-ui

Homebrew tap for [atlantis-ui](https://github.com/undefinedopcode/atlantis-ui):
`atlui`, which runs UIs written in Lua in a terminal pane, drawn with the
Kitty graphics protocol.

## Install

```bash
brew tap undefinedopcode/atlantis-ui
brew trust --formula undefinedopcode/atlantis-ui/atlantis-ui
brew install atlantis-ui
```

Or install directly after tapping and trusting:

```bash
brew install undefinedopcode/atlantis-ui/atlantis-ui
```

The formula builds from source; Homebrew installs Go to build it. The
examples go in `$(brew --prefix)/share/atlantis-ui/examples`:

```bash
atlui "$(brew --prefix)/share/atlantis-ui/examples/dashboard.lua"
atlui new mytool --kind app && atlui mytool.lua
```

### Trust

Recent Homebrew versions require third-party taps/formulae to be trusted. The
commands above trust only this formula, which is the narrowest option. To
trust every formula in the tap instead:

```bash
brew trust undefinedopcode/atlantis-ui
```

Only trust the tap/formula if you trust this repository.

## Upgrade

```bash
brew update
brew upgrade atlantis-ui
```

## Development

The formula lives in `Formula/atlantis-ui.rb`. It downloads Go modules in the
`fetch` phase (network-enabled), then builds `atlui` in the offline `install`
phase. For a new release: tag atlantis-ui, then update `url` and `sha256`
(`curl -sL <url> | shasum -a 256`).

To test locally:

```bash
brew install --build-from-source --formula ./Formula/atlantis-ui.rb
brew test atlantis-ui
brew audit --new --formula atlantis-ui
```
