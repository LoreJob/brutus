# Plugin integrations

Client-specific guides live here; all integrations reuse the same skills under
`skills/`. Some clients require metadata at fixed repository paths, so the
entrypoint files remain there.

| Client | Guide | Required metadata |
| --- | --- | --- |
| GitHub Copilot CLI | [Copilot](copilot/README.md) | `plugin.json`, `.github/plugin/marketplace.json` |
| Claude Code | [Claude](claude/README.md) | `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` |
| Codex | [Codex](codex/README.md) | `plugin.json`, `.agents/plugins/marketplace.json` |

Add a client guide here when its native plugin format and install path are
supported. Do not copy the shared skills into client-specific folders. The
portable root `plugin.json` is shared by Copilot and Codex.
