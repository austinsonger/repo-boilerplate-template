---
name: ask-questions-if-underspecified
description: Clarify requirements before implementing. Use when a request has multiple plausible readings, or when objective, scope, constraints, or "done" are unclear.
---

# Ask Questions If Underspecified

Adapted from [xklob/codex-repo-template](https://github.com/xklob/codex-repo-template).

## When to use

A request is underspecified if, after a quick read of the relevant code, any of
these is still unclear:

- **Objective** — what changes, and what must stay the same
- **Done** — acceptance criteria, examples, edge cases
- **Scope** — which files, components, or users are in and out
- **Constraints** — compatibility, performance, style, dependencies, deadline
- **Reversibility** — migrations, rollout, rollback, blast radius

Multiple plausible interpretations means underspecified.

## When not to use

The request is already clear, or a cheap discovery read answers the gap. Reading
a config file beats asking which config is used.

## Workflow

1. **Ask 1–5 questions, must-haves first.** Prefer questions that eliminate a
   whole branch of work over questions that refine one.
2. **Make answering cheap.** Numbered questions, lettered options, a marked
   default per question, and a fast path — "reply `defaults`, or `1a 2c`".
3. **Pause on anything that depends on the answer.** Do the independent work and
   the low-risk discovery reads meanwhile; do not edit files down a path the
   answer might invalidate.
4. **If told to proceed anyway,** state assumptions as a short numbered list and
   continue under them.
5. **Restate the requirement in 1–3 sentences** once answered, then start.

## Format

```text
1) Scope?
a) Minimal change (default)
b) Refactor the surrounding area
2) Compatibility target?
a) Existing project defaults (default)
b) Also support older versions: <specify>

Reply with: defaults (or 1a 2b)
```

## Anti-patterns

- Asking what a config file or existing pattern would have told you.
- Open-ended questions where a yes/no or multiple choice resolves it faster.
- Asking every question you can think of instead of the ones that change the work.
