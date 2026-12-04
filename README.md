# b2bc-devkit Homebrew tap

Homebrew tap for tools published by [b2bc-devkit](https://github.com/b2bc-devkit).

## Usage

```sh
brew tap b2bc-devkit/tap
brew install b2bc-devkit/tap/android-ui-mcp-server
```

To run the tray app now and at every login:

```sh
brew services start android-ui-mcp-server
```

## Formulae

- `android-ui-mcp-server` — Android MCP server with UI automation, WebView
  support, OCR and image recognition. Ships bare universal binaries
  (no `.app` bundle); see the
  [application repository](https://github.com/b2bc-devkit/android-ui-mcp-server)
  for why distribution avoids casks (quarantine propagation breaks
  direct execution of the MCP proxy).

### Migrating from the retired cask

Versions up to 3.1.1 were installed as a cask. Migrate once with:

```sh
brew uninstall --cask android-ui-mcp-server
brew install b2bc-devkit/tap/android-ui-mcp-server
```
