---
name: my-plan-implement-subagent
description: execute a ready and approved plan via subagent
---

Plan approved.

To execute it, launch the `plan-implementer` subagent (Agent tool, `subagent_type: plan-implementer`). Pass it the path to the plan and the necessary context.
Once the subagent finishes, review all of its changes for:
- correctness
- adherence to the plan
- over-engineering / unnecessary complexity
- YAGNI
- code duplication
