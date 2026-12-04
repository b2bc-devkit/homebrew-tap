# b2bc-devkit Homebrew tap

Private Homebrew tap for tools published by `b2bc-devkit`.

## Requirements

Because both this tap and the application releases are private, your GitHub
account needs read access to:

- `b2bc-devkit/homebrew-tap`
- `b2bc-devkit/android-ui-mcp-server`

Authenticate with GitHub CLI before installing:

```sh
brew install gh
gh auth login
gh auth setup-git
```

`gh auth setup-git` lets `brew tap` clone this private repository over HTTPS.
Alternatively use GitHub SSH keys and tap the SSH URL explicitly.

The download strategy can use the GitHub CLI token automatically. If that is
not available on a machine, export a token explicitly:

```sh
export HOMEBREW_GITHUB_API_TOKEN="$(gh auth token)"
```

## Install

```sh
brew tap b2bc-devkit/tap
brew trust b2bc-devkit/tap
brew install --cask b2bc-devkit/tap/android-ui-mcp-server
```

Homebrew 7 requires the explicit `brew trust` step because casks from
third-party taps can execute installation code.

Upgrade later with:

```sh
brew upgrade --cask b2bc-devkit/tap/android-ui-mcp-server
```

Uninstall with:

```sh
brew uninstall --cask b2bc-devkit/tap/android-ui-mcp-server
```
