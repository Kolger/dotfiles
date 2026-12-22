---
name: my-todo-do
description: execute tasks from my todo list
---

Execute tasks added with the `my-todo` skill.

Take tasks from the project (it is split into sections), pick tasks from the `"To Do"` section, and execute them sequentially.

If there is a single task:
- Do not make commits and do not switch branches.
If there are two or more tasks:
- Create a new branch.
- Make commits between tasks within that branch.

General rules:
- Do not push.
- Move completed tasks to the `"Done"` section.
- Before executing, review all tasks and ask me questions across all of them upfront, as specified in the `/my-ask-do` skill.
- After completion, send a list of what was done and how to verify each change in the browser if there was UI work.
