# Codex

Brutus uses the portable Agent Plugins manifest at the repository root and the
shared `skills/` directory. The repo marketplace exposes that plugin to Codex.

- Plugin manifest: [`plugin.json`](../../plugin.json)
- Marketplace catalog: [`.agents/plugins/marketplace.json`](../../.agents/plugins/marketplace.json)
- Shared skills: [`skills/`](../../skills/)

Register the marketplace:

```bash
codex plugin marketplace add LoreJob/brutus
```

Then install Brutus from Codex's plugin browser. Refresh the marketplace and
its plugin files with:

```bash
codex plugin marketplace upgrade brutus
```
