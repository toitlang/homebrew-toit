# Homebrew tap for Toit

This is the upstream Homebrew tap for the [Toit programming language](https://toitlang.org/).

Until Toit 2.0.0 is released, the formula tracks the development branch and must be installed
with `--HEAD`:

```sh
brew install toitlang/toit/toit --HEAD
```

The formula installs [`esptool`](https://formulae.brew.sh/formula/esptool) by default for ESP32
development. It can be omitted when Toit is only used on the host:

```sh
brew install toitlang/toit/toit --HEAD --without-esptool
```

The tap checks daily for new Toit releases. When a release contains the full
`with-submodules` source archive, automation updates the formula, tests it on
Intel macOS, Apple Silicon, and Linux, and merges the update if all checks pass.

Once Toit 2.0.0 is available, this formula will use its immutable source archive and become
installable without `--HEAD`. The stable formula will then be proposed for `homebrew/core`.

## Jaguar

Jaguar has moved to the official Homebrew repository:

```sh
brew install jaguar
```
