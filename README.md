# Epistates Homebrew tap

Homebrew packages from [Epistates](https://github.com/Epistates).

| Package | Type | What it installs |
|-|-|-|
| `mcp-safari` | cask | [MCPSafari](https://github.com/Epistates/MCPSafari): the Safari extension and its app, which let AI agents drive Safari through the Model Context Protocol, with the `mcp-safari` server inside the app. |
| `mcp-safari-server` | formula | Deprecated: the `mcp-safari` cask includes the server from 0.5.0. |
| `pmetal` | formula | [pmetal](https://github.com/epistates/pmetal): LLM fine-tuning and inference for Apple Silicon. |

## Install

```sh
brew install --cask epistates/tap/mcp-safari
```

This installs MCPSafari.app and links the separate `mcp-safari` executable from the same archive, so the app and server always come from the same release. Since Homebrew 6, Homebrew loads packages from a tap that isn't its own only once you trust them; installing the cask by its full name trusts it.

Then open MCPSafari.app once, turn the extension on in Safari Settings > Extensions, and allow the sites your agent needs from the MCPSafari button in Safari's toolbar. The [MCPSafari README](https://github.com/Epistates/MCPSafari#readme) covers connecting your MCP client.

## Upgrade

```sh
brew upgrade --cask epistates/tap/mcp-safari
```

Naming it in full also trusts it, which an install from before Homebrew 6 needs: a plain `brew upgrade` may keep the version you have.

Coming from 0.4.3 or earlier, which installed the server as the `mcp-safari-server` formula, upgrade that formula first. Its last version stops linking `mcp-safari`, which frees the name for the cask. Then you can remove it:

```sh
brew upgrade epistates/tap/mcp-safari-server
brew upgrade --cask epistates/tap/mcp-safari
brew uninstall mcp-safari-server
```

A plain `brew upgrade` does the first two in that order. If you upgraded the cask first, `mcp-safari` goes missing once the formula is upgraded: `brew reinstall --cask epistates/tap/mcp-safari` links it again.

## Check what you downloaded

MCPSafari's app is signed with a Developer ID and notarized by Apple. Each file in an MCPSafari release also has a signed build provenance attestation, which ties it to the GitHub Actions run and the commit that built it. To check the files Homebrew downloaded, with the [GitHub CLI](https://cli.github.com):

```sh
brew fetch --cask epistates/tap/mcp-safari
gh attestation verify "$(brew --cache --cask epistates/tap/mcp-safari)" --repo Epistates/MCPSafari
```

Every cask and formula here pins each download to its SHA-256, so Homebrew refuses a file that differs from the one the release published.

## Uninstall

```sh
brew uninstall --cask mcp-safari        # quits and removes the app
brew uninstall --zap --cask mcp-safari  # also removes its settings, tokens and extension data
```

## Problems

Report a problem with a package itself on its own repository: [MCPSafari issues](https://github.com/Epistates/MCPSafari/issues) or [pmetal issues](https://github.com/epistates/pmetal/issues). Use this repository's issues for a broken formula or cask.
