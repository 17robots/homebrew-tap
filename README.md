# 17robots Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for the **[17robots](https://17robots.github.io/)** infrastructure suite (Apple Silicon macOS and Linux `x86_64`/`aarch64`).

## Install

```sh
brew tap 17robots/tap

# Install the full suite (includes bash, zsh, and fish completions automatically)
brew install dcf dam desk dial door draw deck
```

Or install any single tool directly:

```sh
brew install 17robots/tap/dam
brew install 17robots/tap/desk
brew install 17robots/tap/dial
brew install 17robots/tap/door
brew install 17robots/tap/draw
brew install 17robots/tap/deck
brew install 17robots/tap/dcf
```

## Included Formulas

| Formula | Description |
| :--- | :--- |
| `dcf` | Typed configuration format, schema validator & LSP |
| `dam` | DCF-native Infrastructure as Code engine + built-in providers |
| `desk` | Single-binary container & workload orchestrator |
| `dial` | Shamir-sealed secrets, Transit KMS, PKI CA & TOTP vault |
| `door` | Zero-trust access gateway, JIT approvals & web app launcher |
| `draw` | Schema-checked OCI container & VM image builder |
| `deck` | Local recipe runner & approval-gated pipeline server |

## Keeping Formulas Up to Date

```sh
./scripts/update.sh           # refresh all formulas from latest GitHub Releases SHA256SUMS.txt
./scripts/update.sh dam desk  # refresh specific formulas
```
