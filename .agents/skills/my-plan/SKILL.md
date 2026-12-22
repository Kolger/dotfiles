---
name: my-plan
description: create an implementation plan
---

# Turning an Idea (or Task) into a Specification

## Overview

Critically discuss new functionality through natural collaborative dialogue.

Do not make any code changes unless I explicitly ask you to.

Outcome of the dialogue: a Markdown plan file containing `[ ]` checklists to track completed stages and tasks.

## Process

**Understanding the idea:**
- First inspect the current state of the project (files, docs, recent commits)
- Ask questions to clarify the idea
- Prefer multiple-choice questions where possible, though open-ended questions are fine too
- Focus on understanding: goals, constraints, and success criteria

**Exploring approaches:**
- Propose 2-3 distinct approaches with trade-offs when needed. If the solution is obvious, do not propose poor alternatives just for the sake of having options, to avoid mistakes and bad design decisions.
- Present options conversationally along with your recommendation and reasoning.
- Duplication vs. abstraction — when code repeats, ask the user: prefer duplication (simpler, no coupling) or abstraction (DRY, but adds complexity)? Explain the trade-offs before deciding.
- Lead with a recommendation — have an opinion, explain why, and leave the choice to the user.
- Follow YAGNI — cut unnecessary features from all designs and keep scope minimal.

**Presenting the design:**
- Once you believe you understand what you are building, present a specification that is concise yet sufficient for an implementer to build without ambiguity. Save it in Markdown at `docs/plans/<current_date>-<plan-name>.md`.

**Final plan:**
- The written plan must be exact and final, with no open alternatives inside the plan. Ask me all questions before creating the plan, and write only the final implementation specification into the plan file.

**Testing:**
- Include unit testing for every task in the plan.

## After Writing the Plan
- Give the user a concise yet comprehensive summary of the implementation architecture and functionality.
