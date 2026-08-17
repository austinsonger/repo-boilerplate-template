# plans/

One file per unit of work, written before the work and committed with it, so an
agent picking the task up has the same context the author had.

- `NNN-short-name.md` — the plan.
- `NNN-short-name/` — optional assets the plan refers to (mockups, transcripts,
  captured output).

Plans record intent and approach. ADRs in [`../docs/decisions/`](../docs/decisions/)
record decisions worth outliving the work.

## Template

```markdown
# NNN: Title

## Goal

What changes, and what stays the same.

## Context

Files to read first. Constraints. What already exists.

## Steps

1.
2.

## Done when

- [ ] Acceptance criteria
- [ ] Verification: the command to run and the output that proves it works.
```
