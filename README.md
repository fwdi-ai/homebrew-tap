# Forward Intelligence Homebrew Tap

Official Homebrew tap for the [Forward Intelligence](https://www.forwardintelligence.ai) native CLI (`fwdi`).

## Install

```bash
brew install fwdi-ai/tap/fwdi
```

Or tap first and install:

```bash
brew tap fwdi-ai/tap
brew install fwdi
```

## Verify

```bash
fwdi version
fwdi doctor --offline
```

## Upgrade

```bash
brew update
brew upgrade fwdi-ai/tap/fwdi
```

## Uninstall

```bash
brew uninstall fwdi
brew untap fwdi-ai/tap
```

## Release Artifacts & Provenance

All release binaries, `SHA256SUMS`, Sigstore Cosign keyless bundles (`.sigstore.json`), and SLSA provenance attestations are published at [github.com/fwdi-ai/fwdi-rs/releases](https://github.com/fwdi-ai/fwdi-rs/releases).

## Documentation

See the [Rust CLI & SDK documentation](https://www.forwardintelligence.ai/docs/rust-sdk-and-cli) for authentication (`fwdi auth login --browser`, service accounts, and keyless OIDC), output formats (`--output json|table|yaml`), and full command reference.
