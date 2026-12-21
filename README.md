# Homebrew tap for firestoned

[Homebrew](https://brew.sh) formulae for the command line tools of [firestoned](https://github.com/firestoned).

| Formula | What it is |
|---|---|
| `bindy` | [The BIND9 DNS operator for Kubernetes](https://github.com/firestoned/bindy). Also installs shell completions |
| `firestone` | [Generates API specifications, clients and servers from resource schemas](https://github.com/firestoned/firestone) |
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

## Updates

The workflow `update.yaml` keeps every formula at the latest release of its project. It runs every hour, and can be started right after a release:

```zsh
gh workflow run update.yaml -R firestoned/homebrew-tap
gh workflow run update.yaml -R firestoned/homebrew-tap -f formula=firestone
```

For each formula it finds the latest release of the repository its URLs point at, and takes the new checksums from that release's `checksums.sha256`. It checks the result with `brew style` and `brew audit --strict`, installs and tests it, then commits it with the workflow's own token. The formulas are written here, and a release gives only the version and the checksums, so no project needs a token for this tap, and no code from another repository runs.

A project's release must attach `checksums.sha256` with every file a formula downloads. If one is missing, the formula keeps its version and the workflow fails.

To add a formula, write it in `Formula/` with the URLs of a release, and open a pull request: the same checks run on it. Report problems with a project in its repository.
