# homebrew-tap

[![bump](https://github.com/DevYukine/homebrew-tap/actions/workflows/bump.yml/badge.svg)](https://github.com/DevYukine/homebrew-tap/actions/workflows/bump.yml)
[![Sponsor](https://img.shields.io/badge/Sponsor-DevYukine-EA4AAA?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/DevYukine)

Homebrew tap for software by DevYukine.

[Packages](#packages) · [Install](#install) · [Update and uninstall](#update-and-uninstall)

## Packages

| Package | Runs on | What it is |
|---|---|---|
| `rom-converto` | macOS, Linux | [rom-converto](https://github.com/DevYukine/rom-converto) command line tool |
| `rom-converto-gui` | macOS | [rom-converto](https://github.com/DevYukine/rom-converto) desktop app (cask) |

## Install

Add the tap and trust it once. Homebrew only loads packages from taps you trust.

```sh
brew tap devyukine/tap
brew trust devyukine/tap
```

Then install what you need:

```sh
brew install rom-converto              # command line tool
brew install --cask rom-converto-gui   # desktop app
```

The rom-converto desktop app is not notarized. On first launch, open **System Settings > Privacy & Security** and click **Open Anyway**.

## Update and uninstall

```sh
brew upgrade                              # update command line tools
brew upgrade --cask rom-converto-gui      # update the desktop app
brew uninstall rom-converto               # remove the command line tool
brew uninstall --cask rom-converto-gui    # remove the desktop app
```

The rom-converto desktop app also updates itself, so `brew upgrade` skips it unless you name it.

## How updates arrive

A new release of a listed project starts the [bump](.github/workflows/bump.yml) workflow. It updates the version and checksums, installs and tests the package on macOS and Linux, and commits the change.

## Contributing

Fixes are welcome. Open an issue first for larger changes. Use [Conventional Commits](https://www.conventionalcommits.org/) for commit messages.

## License

[MIT](LICENSE)
