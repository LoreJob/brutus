---
name: brutus-exit
description: Stop the active Brutus screening immediately when the user explicitly invokes /brutus-exit.
disable-model-invocation: true
---

# Exit Brutus

Stop the current Brutus workflow immediately. Do not ask for documents, read
or reuse the session CV, evaluate, or issue a verdict.

Reply briefly in the user's language:

```
BRUTUS — STOPPED

Screening stopped. No verdict issued.
```

This does not uninstall Brutus or delete messages/files from chat history.
