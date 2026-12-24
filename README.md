# Epistates Homebrew tap

Homebrew packages from [Epistates](https://github.com/Epistates).

## pmetal

Install [pmetal](https://github.com/epistates/pmetal) for LLM fine-tuning and inference on Apple silicon.

```sh
brew install epistates/tap/pmetal
```

## MCPSafari has moved to Homebrew

New installations use the [official cask](https://formulae.brew.sh/cask/mcpsafari). It includes the Safari extension, app and `mcp-safari` command.

```sh
brew install --cask mcpsafari
open -a MCPSafari
```

Follow the [setup guide](https://github.com/Epistates/MCPSafari/blob/main/docs/setup.md) to enable the extension and connect your MCP client.

### Migrate an existing installation

Quit MCPSafari and your MCP clients. If you still have the separate server formula from v0.4.3 or earlier, run `brew upgrade epistates/tap/mcp-safari-server` first. Its final version frees the command name for the cask.

```sh
brew update
brew list --cask --versions
```

Homebrew uses `tap_migrations.json` to move `mcp-safari` to `mcpsafari`. If the list shows `mcpsafari`, run `brew upgrade --cask mcpsafari`. If it still shows only `mcp-safari`, switch manually without `--zap` to preserve settings and tokens.

```sh
brew uninstall --cask mcp-safari
brew install --cask mcpsafari
```

Once the new cask supplies `mcp-safari`, remove the old formula with `brew uninstall --formula mcp-safari-server` if installed. Keep this tap if you use pmetal. Otherwise you can run `brew untap epistates/tap`.

## Check what you downloaded

MCPSafari's app is signed with a Developer ID and notarized by Apple. Each file in an MCPSafari release also has a signed build provenance attestation, which ties it to the GitHub Actions run and the commit that built it. To check the files Homebrew downloaded, with the [GitHub CLI](https://cli.github.com):

```sh
brew fetch --cask mcpsafari
gh attestation verify "$(brew --cache --cask mcpsafari)" --repo Epistates/MCPSafari
```

Every cask and formula here pins each download to its SHA-256, so Homebrew refuses a file that differs from the one the release published.

## Uninstall

```sh
brew uninstall --cask mcpsafari         # quits and removes the app
brew uninstall --zap --cask mcpsafari   # also removes its settings, tokens and extension data
```

## Problems

Report a problem with a package itself on its own repository: [MCPSafari issues](https://github.com/Epistates/MCPSafari/issues) or [pmetal issues](https://github.com/epistates/pmetal/issues). Use this repository’s issues for a broken formula or migration.
