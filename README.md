# Homebrew tap for firestoned

[Homebrew](https://brew.sh) formulae for the command line tools of [firestoned](https://github.com/firestoned).

| Formula | What it is |
|---|---|
| `bindy` | [The BIND9 DNS operator for Kubernetes](https://github.com/firestoned/bindy). Also installs shell completions |
| `firestone` | [Generates API specifications, clients and servers from resource schemas](https://github.com/firestoned/firestone). Available from version 0.12.0, which is not released yet |
| `mediatore` | [Runs code in a throwaway virtual machine that acts for you without your login](https://github.com/firestoned/mediatore). macOS on Apple silicon and Linux on Intel only |

## Install

```zsh
brew install firestoned/tap/firestone
brew install firestoned/tap/bindy
brew install firestoned/tap/mediatore
```

Or add the tap first:

```zsh
brew tap firestoned/tap
brew install firestone bindy mediatore
```

## Upgrade

```zsh
brew update
brew upgrade firestone bindy mediatore
```

## Changes

The release workflow of each project writes its file in `Formula/`, so do not edit those here: the next release replaces them. Until bindy and mediatore do that, their formulas are updated here by hand. Report problems in the repository of the project.
