# Claude Code

Brutus installs as a Claude Code plugin and reads skills from the repository's
shared `skills/` directory.

- Plugin manifest: [`.claude-plugin/plugin.json`](../../.claude-plugin/plugin.json)
- Marketplace catalog: [`.claude-plugin/marketplace.json`](../../.claude-plugin/marketplace.json)
- Shared skills: [`skills/`](../../skills/)

Claude Code expects plugin metadata under `.claude-plugin/`; keep these
entrypoints there.

Install with:

```bash
claude plugin marketplace add LoreJob/brutus
claude plugin install brutus@brutus
```
