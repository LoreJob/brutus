---
name: brutus-update
description: Update the installed Brutus skills or Brutus plugin from LoreJob/brutus to the latest version when the user explicitly invokes /brutus-update.
disable-model-invocation: true
---

# Update Brutus

Update only Brutus from `LoreJob/brutus`. This updates the installed skill or
plugin, not a local clone of the source repository. The user's direct
`/brutus-update` invocation authorizes this targeted update.

## Select the installed distribution

Use the installation manager for the current client. Do not guess or run
multiple unrelated update mechanisms. If the manager or installation scope is
unclear, ask the user which installation to update.
If terminal execution is unavailable, give the user the exact command instead;
never claim the update ran.

### Skills CLI installation

For skills installed with Vercel's Skills CLI, update only Brutus skills from
the upstream repository. Check the installed skill list and run the matching
scope command, using both if Brutus is installed in both scopes:

```bash
npx skills update brutus brutus-update brutus-exit --source LoreJob/brutus --project
npx skills update brutus brutus-update brutus-exit --source LoreJob/brutus --global
```

Do not pass `--bypass-audit` or force through a security warning. If local
changes, conflicts, a security warning, or a confirmation prompt appears,
stop and show the user what needs review. Do not update unrelated skills.
Do not pass `--yes`. If the current shell cannot show interactive audit or
confirmation prompts, give the commands to the user instead of running them.

### Copilot CLI plugin installation

If Brutus is installed as the Copilot plugin from this repository's
marketplace, run:

```bash
copilot plugin update brutus@brutus
```

### Claude Code plugin installation

If Brutus is installed as the Claude Code plugin from this repository's
marketplace, run:

```bash
claude plugin update brutus@brutus
```

### Codex plugin installation

If Brutus is installed from this repository's Codex marketplace, refresh the
marketplace and its plugin files with:

```bash
codex plugin marketplace upgrade brutus
```

### Other client-native installations

Use that client's documented plugin or skill updater only if it can target
Brutus from `LoreJob/brutus`. Otherwise, report that this installation cannot
be updated automatically by this command and give the user the supported
Skills CLI install/update path. Never claim success unless the update command
confirms it.

After a successful update, tell the user to start a new conversation or reload
the plugin if the client requires it. Do not claim the running session's
already-loaded instructions changed.
