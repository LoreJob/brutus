# Native plugin integrations

Brutus provides native plugin metadata for both Copilot CLI and Claude Code.
Both integrations load the same skills from `skills/`; there are no
client-specific copies.

| Client | Plugin manifest | Marketplace catalog |
| --- | --- | --- |
| GitHub Copilot CLI | `plugin.json` | `.github/plugin/marketplace.json` |
| Claude Code | `.claude-plugin/plugin.json` | `.claude-plugin/marketplace.json` |

Copilot expects its manifest at the repository root and its marketplace catalog
under `.github/plugin/`. Claude Code expects its metadata under
`.claude-plugin/`, so that directory is not the only plugin integration.
