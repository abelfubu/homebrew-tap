# abelfubu Homebrew Tap

Homebrew casks for native macOS apps maintained by [@abelfubu](https://github.com/abelfubu).

## Install

```sh
brew tap abelfubu/tap
brew trust abelfubu/tap
brew install --cask azterm
# or
brew install --cask gh-inbox
# or
brew install --cask jira-sprint
```

You can also install without adding the tap permanently:

```sh
brew install --cask abelfubu/tap/azterm
brew install --cask abelfubu/tap/gh-inbox
brew install --cask abelfubu/tap/jira-sprint
```

## Applications

| Cask | Application | Dependencies |
| --- | --- | --- |
| `azterm` | Keyboard-first Azure resource explorer | `azure-cli` |
| `gh-inbox` | Keyboard-driven native GitHub pull-request inbox | `gh` |
| `jira-sprint` | Keyboard-driven native Jira current-sprint list | `acli` |

`gh-inbox` and `jira-sprint` require macOS 14 or newer. All apps include Apple Silicon and Intel binaries. Releases are ad-hoc signed, not notarized; macOS may require **right-click → Open** on first launch.

## Update a cask

Tagged app releases automatically send an `update-cask` repository dispatch. The `update-cask.yml` workflow downloads the release asset, updates the cask version and SHA-256, runs Homebrew audit/style checks, and commits and pushes the result.

To update manually after publishing a GitHub release:

```sh
./scripts/update-cask.sh azterm 0.1.0
./scripts/update-cask.sh gh-inbox 0.1.0
./scripts/update-cask.sh jira-sprint 0.1.0
```

You can also run **Update cask** through GitHub's manual workflow dispatch with a cask name and semantic version.

## Quak

Unsigned macOS beta applications. Install with `brew install --cask abelfubu/tap/quak-review`. Also available: `quak-db` and `quak-gh`. Install the launcher with `brew install abelfubu/tap/quak`. The apps are not notarized; macOS can show a Gatekeeper warning. `quak gh` and `quak review` require `gh` and `gh auth login`.
