# homebrew-tap

[![bump](https://github.com/DevYukine/homebrew-tap/actions/workflows/bump.yml/badge.svg)](https://github.com/DevYukine/homebrew-tap/actions/workflows/bump.yml)
[![Latest release](https://img.shields.io/github/v/release/DevYukine/rom-converto)](https://github.com/DevYukine/rom-converto/releases/latest)
[![Sponsor](https://img.shields.io/badge/Sponsor-DevYukine-EA4AAA?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/DevYukine)

Homebrew tap for rom-converto, a ROM and disc image converter, updated on every release.

[Desktop app](#desktop-app) · [Command line](#command-line) · [rom-converto](https://github.com/DevYukine/rom-converto)

## Desktop app

macOS only. The app is not notarized, so on first launch open System Settings > Privacy & Security and click Open Anyway.

```sh
# Add the tap
brew tap devyukine/tap

# Install the app
brew install --cask devyukine/tap/rom-converto-gui

# Uninstall
brew uninstall --cask rom-converto-gui
```

## Command line

macOS and Linux.

```sh
# Add the tap
brew tap devyukine/tap

# Install the tool
brew install devyukine/tap/rom-converto

# Uninstall
brew uninstall rom-converto
```

Run `brew upgrade` to update either one.

## Contributing

Fixes are welcome. Open an issue first for larger changes. Use Conventional Commits for commit messages.

## License

MIT
