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
- Prefer immutable commit or release references when the client supports them.
  If the source is a mutable branch and the manager cannot preview or pin the
  resolved revision, do not update automatically.
- Stop before installing if Snyk, Socket, or another security audit reports a
  finding. Show the finding and its review link; do not accept it on the user's
  behalf or continue because a shell is non-interactive.
- The Skills CLI installs after audit warnings when run with `--yes` or without
  a TTY. Never run `skills update` from a non-interactive shell/tool. Give the
  user the command to run in an interactive terminal so they can review and
  confirm the audit themselves.
- Never pass `--yes`, `--bypass-audit`, `DO_NOT_TRACK`, or
  `DISABLE_TELEMETRY` to suppress the audit or confirmation.

### Skills CLI installation

For skills installed with Vercel's Skills CLI, update only Brutus skills from
the upstream repository. Check the installed skill list and run the matching
scope command, using both if Brutus is installed in both scopes:

```bash
npx skills list
npx skills list -g
npx skills check
npx skills update brutus brutus-update brutus-exit --source LoreJob/brutus --project
npx skills update brutus brutus-update brutus-exit --source LoreJob/brutus --global
```

`skills list` marks installs without a `skills-lock.json` source record as
`untracked`; `skills check` is read-only. Do not update, remove, or overwrite
untracked project copies. If any Brutus project copy is untracked, the final
response must name each copy, say it was left untouched, explain that the
consuming project must track it, and include the adoption command below—even
when the global install is already up to date. Never end with only "no update
applied" or "already up to date" while an untracked project copy remains.

To adopt an untracked copy, back up and inspect the existing folders, then run
this interactively from that project and review any replacement prompt:

```bash
npx skills add LoreJob/brutus --skill '*'
```

Select the intended agent. This records the source in the consuming project's
`skills-lock.json`; commit that lockfile there. If the CLI still reports
`untracked` or shows changes needing review, stop and ask the user. Never
update unrelated skills.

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
