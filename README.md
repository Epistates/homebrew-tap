# Epistates Homebrew tap

Homebrew packages from [Epistates](https://github.com/Epistates).

| Package | Type | What it installs |
|-|-|-|
| `mcp-safari` | cask | [MCPSafari](https://github.com/Epistates/MCPSafari): the Safari extension and its app, which let AI agents drive Safari through the Model Context Protocol. It installs `mcp-safari-server` as well. |
| `mcp-safari-server` | formula | The `mcp-safari` MCP server on its own. |
| `pmetal` | formula | [pmetal](https://github.com/epistates/pmetal): LLM fine-tuning and inference for Apple Silicon. |

## Install

```sh
brew trust --formula epistates/tap/mcp-safari-server
brew install --cask epistates/tap/mcp-safari
```

Since Homebrew 6, Homebrew loads packages from a tap that isn't its own only once you trust them. Installing a cask by its full name trusts that cask, but not the formula it depends on, so the first line trusts that one formula. Without it the install stops at "Refusing to load formula epistates/tap/mcp-safari-server from untrusted tap". Following Homebrew's advice, trust the packages you use rather than the whole tap: `brew trust epistates/tap` would trust everything here, now and later.

Then open MCPSafari.app once, turn the extension on in Safari Settings > Extensions, and allow the sites your agent needs from the MCPSafari button in Safari's toolbar. The [MCPSafari README](https://github.com/Epistates/MCPSafari#readme) covers connecting your MCP client.

## Upgrade

Name both MCPSafari parts in full, server first, so the app and server stay in step:

```sh
brew upgrade epistates/tap/mcp-safari-server
brew upgrade --cask epistates/tap/mcp-safari
```

Naming them also trusts them, which an install from before Homebrew 6 needs: a plain `brew upgrade` may keep the version you have.

## Check what you downloaded

MCPSafari's app is signed with a Developer ID and notarized by Apple. Each file in an MCPSafari release also has a signed build provenance attestation, which ties it to the GitHub Actions run and the commit that built it. To check the files Homebrew downloaded, with the [GitHub CLI](https://cli.github.com):

```sh
brew fetch --cask epistates/tap/mcp-safari
brew fetch --formula epistates/tap/mcp-safari-server
gh attestation verify "$(brew --cache --cask epistates/tap/mcp-safari)" --repo Epistates/MCPSafari
gh attestation verify "$(brew --cache --formula epistates/tap/mcp-safari-server)" --repo Epistates/MCPSafari
```

Every cask and formula here pins each download to its SHA-256, so Homebrew refuses a file that differs from the one the release published.

## Uninstall

```sh
brew uninstall --cask mcp-safari        # quits and removes the app
brew uninstall --zap --cask mcp-safari  # also removes its settings, tokens and extension data
brew uninstall mcp-safari-server
```

## Problems

Report a problem with a package itself on its own repository: [MCPSafari issues](https://github.com/Epistates/MCPSafari/issues) or [pmetal issues](https://github.com/epistates/pmetal/issues). Use this repository's issues for a broken formula or cask.
