---
name: brutus-update
description: Update the installed Brutus skills or Brutus plugin from LoreJob/brutus to the latest version when the user explicitly invokes /brutus-update.
disable-model-invocation: true
---

# Update Brutus

Update only Brutus from `LoreJob/brutus`. This targets the installed skill or
plugin, not a local clone of the source repository. A direct `/brutus-update`
invocation authorizes checking for an update, not applying an unreviewed
version.

## Select the installed distribution

Use the installation manager for the current client. Do not guess or run
multiple unrelated update mechanisms. If the manager or installation scope is
unclear, ask the user which installation to update.
If terminal execution is unavailable, give the user the exact command instead;
never claim the update ran.

## Review before changing installed files

- Identify the installed distribution, scope, current version/source, and
  target revision before updating. Show the user the target and any available
  diff or audit details; get explicit approval for that target.
- Require a full commit SHA for every target. Branch names and tags can move;
  never install or update from a mutable ref. Show the SHA and source before
  asking approval.
- Resolve a branch target through the client's normal GitHub access. In a
  terminal, `gh api repos/LoreJob/brutus/commits/main --jq .sha` returns the
  current `main` commit; verify the full SHA and show it to the user. A SHA
  identifies content but does not, by itself, establish that the source owner
  is trusted.
- If the manager cannot target that exact SHA or show a reviewable diff, do not
  run its update command. Explain the limitation and let the user choose
  whether to proceed manually.
- Stop before installing if Snyk, Socket, or another security audit reports a
  finding. Show the finding and its review link; do not accept it on the user's
  behalf or continue because a shell is non-interactive.
- The Skills CLI installs after audit warnings when run with `--yes` or without
  a TTY. Never run `skills add` or `skills update` from a non-interactive
  shell/tool. Give the user the command to run in an interactive terminal so
  they can review and confirm the audit themselves.
- Never pass `--yes`, `--bypass-audit`, `DO_NOT_TRACK`, or
  `DISABLE_TELEMETRY` to suppress the audit or confirmation.

All supported update commands target Brutus skill/plugin files in the selected
user or project scope only. They do not update operating-system services or
packages.

### Skills CLI installation

For skills installed with Vercel's Skills CLI, update only Brutus skills from
the upstream repository. Check the installed skill list and run the matching
scope command, using both if Brutus is installed in both scopes:

```bash
npx skills list
npx skills list -g
npx skills check
```

`skills list` marks installs without a `skills-lock.json` source record as
`untracked`; `skills check` is read-only and can exit `1` for updates or local
changes in any source. Inspect its output: report Brutus status separately
from unrelated skill updates, and never update unrelated skills.

Do not update, remove, or overwrite untracked project copies. If any Brutus
project copy is untracked, the final response must name each copy, say it was
left untouched, explain that the consuming project must track it, and provide
the pinned adoption command—even when the global install is already up to
date. Never end with only "no update applied" or "already up to date" while an
untracked project copy remains.

To adopt or update a tracked Skills CLI installation, first resolve and show
the full commit SHA for `LoreJob/brutus`. Ask the user to back up and inspect
existing folders, then provide this command with `<full-commit-sha>` replaced
by the reviewed SHA:

```bash
npx skills add LoreJob/brutus@<full-commit-sha> --skill '*'
```

Add `--global` only for a global installation. Run the command interactively,
select the intended agent, review the audit and replacement prompt, and verify
the source record in `skills-lock.json`. Commit that lockfile in the consuming
project. If the source SHA, audit, replacement, or resulting lockfile needs
review, stop and ask the user. Because a pinned source may not advance
automatically, resolve and approve a new SHA on each future update.

### Copilot CLI plugin installation

If Brutus is installed as the Copilot plugin from this repository's
marketplace, inspect its source ref first. Do not run the mutable marketplace
update command unless the target resolves to the reviewed full commit SHA:

```bash
copilot plugin update brutus@brutus
```

### Claude Code plugin installation

If Brutus is installed as the Claude Code plugin from this repository's
marketplace, inspect its source ref first. Do not run the mutable marketplace
update command unless the target resolves to the reviewed full commit SHA:

```bash
claude plugin update brutus@brutus
```

### Codex plugin installation

If Brutus is installed from this repository's Codex marketplace, refresh the
marketplace and its plugin files only when its source is pinned to the reviewed
full commit SHA:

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
