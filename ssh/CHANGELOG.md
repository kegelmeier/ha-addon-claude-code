# Changelog

## 1.1.3

- Claude Code 2.1.357 → 2.1.358
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.1.2

- Claude Code 2.1.355 → 2.1.357
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.1.1

- Claude Code 2.1.353 → 2.1.355
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.1.0

- Runs a T3 Code server, so T3 Code can use the app as an environment.
  New options under `t3`: `enabled`, `channel` and `lan`.
- Carries Debian's glibc runtime instead of gcompat. T3 Code's Linux
  release needs glibc, which gcompat cannot provide.

## 1.0.8

- Claude Code 2.1.352 → 2.1.353
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.7

- Claude Code 2.1.351 → 2.1.352
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.6

- Claude Code 2.1.348 → 2.1.351
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.5

- Claude Code 2.1.347 → 2.1.348
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.4

- Claude Code 2.1.346 → 2.1.347
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.3

- Claude Code 2.1.341 → 2.1.346
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.2

- Claude Code 2.1.337 → 2.1.341
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.1

- Claude Code 2.1.336 → 2.1.337
  ([release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md))

## 1.0.0

- Forked from jantimon/ha-addon-claude-code and given real version numbers,
  so Home Assistant shows updates for this app.
- Claude Code 2.1.336, pinned with `CLAUDE_CODE_VERSION` in the Dockerfile.
  A daily GitHub Action bumps it and releases a new app version.
- Drop the base image's apk version pins and upgrade it before installing,
  so the build no longer fails on mismatched musl/openssl `-dev` packages.
- Claude Code's own auto-updater is disabled; updates come through
  Home Assistant.
