# GitHub Copilot CLI

Brutus installs as a Copilot Agent Plugin and reads skills from the repository's
shared `skills/` directory.

- Plugin manifest: [`plugin.json`](../../plugin.json)
- Marketplace catalog: [`.github/plugin/marketplace.json`](../../.github/plugin/marketplace.json)
- Shared skills: [`skills/`](../../skills/)

Copilot requires its manifest at the repository root and its marketplace
catalog under `.github/plugin/`; keep these entrypoints there.

Install with:

```bash
copilot plugin marketplace add LoreJob/brutus
copilot plugin install brutus@brutus
```
