# Changelog

## 1.0.0

- Forked from jantimon/ha-addon-claude-code and given real version numbers,
  so Home Assistant shows updates for this app.
- Claude Code 2.1.336, pinned with `CLAUDE_CODE_VERSION` in the Dockerfile.
  A daily GitHub Action bumps it and releases a new app version.
- Claude Code's own auto-updater is disabled; updates come through
  Home Assistant.
