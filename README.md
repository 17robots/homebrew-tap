# 17robots Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for the **[17robots](https://17robots.github.io/)** language, editor, and infrastructure suite (Apple Silicon macOS and Linux `x86_64`/`aarch64`).

## Install

```sh
brew tap 17robots/tap

# Try Dyn + DCF (language & typed config)
brew install dyn dcf

# Install the infrastructure stack (includes bash, zsh, and fish completions automatically)
brew install dcf dam desk dial door draw deck

# Install the DNA modal editor
brew install dna
```

Or install any single tool directly:

```sh
brew install 17robots/tap/dyn
brew install 17robots/tap/dcf
brew install 17robots/tap/dna
brew install 17robots/tap/dam
brew install 17robots/tap/desk
brew install 17robots/tap/dial
brew install 17robots/tap/door
brew install 17robots/tap/draw
brew install 17robots/tap/deck
```

## Included Formulas

| Formula | Platforms | Description |
| :--- | :--- | :--- |
| `dyn` | macOS ARM64, Linux `x86_64` | Compiled systems programming language & self-contained SDK (preview) |
| `dcf` | macOS ARM64, Linux `x86_64`/`aarch64` | Typed configuration format, schema validator & LSP |
| `dna` | macOS ARM64, Linux `x86_64` | Native modal code editor for desktop (OpenGL) and terminal (`--tui`) (preview) |
| `dam` | macOS ARM64, Linux `x86_64`/`aarch64` | DCF-native Infrastructure as Code engine + built-in providers |
| `desk` | macOS ARM64, Linux `x86_64`/`aarch64` | Single-binary container & workload orchestrator |
| `dial` | macOS ARM64, Linux `x86_64`/`aarch64` | Shamir-sealed secrets, Transit KMS, PKI CA & TOTP vault |
| `door` | macOS ARM64, Linux `x86_64`/`aarch64` | Zero-trust access gateway, JIT approvals & web app launcher |
| `draw` | macOS ARM64, Linux `x86_64`/`aarch64` | Schema-checked OCI container & VM image builder |
| `deck` | macOS ARM64, Linux `x86_64`/`aarch64` | Local recipe runner & approval-gated pipeline server |

## Keeping Formulas Up to Date

`scripts/update.sh` verifies `SHA256SUMS.txt.minisig` Ed25519 signatures against [`17robots/kit`'s pinned release key](https://github.com/17robots/kit/blob/main/dyn/kit/release_keys.txt) (`13081604649E754A`, via `minisign` or OpenSSL 3+) on all signed infra releases (`dam`, `desk`, `dial`, `door`, `draw`, `deck`) and verifies SHA-256 checksums for every formula (including `dcf`, `dyn`, and `dna`) before writing:

```sh
./scripts/update.sh           # refresh all formulas from latest GitHub Releases
./scripts/update.sh dam desk  # refresh specific formulas
./scripts/update.sh dyn dna   # refresh preview formulas
```

### Automated Bumps

[`.github/workflows/bump.yml`](.github/workflows/bump.yml) keeps formulas synchronized automatically via three triggers:

1. **`repository_dispatch` (`release-published`)** — triggered by release workflows as soon as a new tag is published (accepts optional `client_payload.tool` and `client_payload.tag`).
2. **Daily `schedule` cron** — catches any release even if a dispatch is missed.
3. **`workflow_dispatch`** — manual trigger for all formulas or a specific subset.

Every run verifies Ed25519 signatures, checks Ruby syntax (`ruby -c Formula/*.rb`), lints `scripts/update.sh` with `shellcheck`, and confirms HTTP 200 on every release tarball URL before committing to `main` (or opening/updating a PR if `main` is protected).
