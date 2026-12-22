---
name: my-review
description: review changes with a subagent
---

Use a subagent (e.g., `reviewer`, with the default model — do not specify a model), then evaluate which suggested fixes make sense and which do not.

Arguments (if provided) define the review scope:

- No arguments — review uncommitted changes.
- `branch` — review all changes in the current branch relative to the base branch.
- Any other value — follow the instructions in the argument.

For important findings that you agree with:
- explain them to me in a separate message
- fix P0/P1 immediately
- fix P2/P3 only if they do not significantly complicate the codebase
- when in doubt, ask me using the interactive questions tool
