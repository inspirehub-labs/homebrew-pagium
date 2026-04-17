# homebrew-pagium

Homebrew tap for [pagium-cli](https://pagium.app) — the agent-first CLI for Pagium vaults.

## Install

```bash
brew install inspirehub-labs/pagium/pagium-cli
```

This is equivalent to:

```bash
brew tap inspirehub-labs/pagium
brew install pagium-cli
```

## Status

The formula for `v0.3.0` is committed, but the `sha256` checksums are currently
placeholders. They will be filled in when the first release tag is pushed
(Task 37 of the CLI implementation plan). Until then, `brew install` against
this tap will fail. Use the curl installer
(`curl -fsSL https://pagium.app/install.sh | sh`) or the in-app "Install CLI"
button in the desktop app during the pre-release window.
