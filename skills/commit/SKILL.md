---
name: commit
description:
  Provides a standardized commit message template. Use when making making user
  invoked or agent invoked commits.
---

# Commit

## Quick start

Use Conventional Commits: type(scope): subject

## Definitions

- **summary**

  Short summary below 50 chars.

- **Description**

  Detailed description — what changed and why. Wrap at ~72 chars.

  Include:
  - Key decisions made
  - Which files changed
  - Blockers or notes for next iteration.

### Template

```
<type>(<scope>): <summary>

<description>

Testing:
- <what was tested>
- <how to reproduce>

References:              # include only if any of the two below exist
Closes #<issue-number>   # include only if a related issue exists
QA: #<qa-issue-number>   # include only if a QA issue was created
```

Trailers (Closes / QA) must be the last lines of the commit message. Place each
trailer on its own line.

## Workflows

1. Choose a commit type: feat, fix, docs, style, refactor, perf, test, chore.
2. Add a scope when it helps locate the change (e.g., parser, api, ui).
3. Write a short, imperative subject (<=50 chars).
4. Leave a blank line, then add a detailed body explaining motivation and notes
   for reviewers.
5. Add a Testing section describing verification steps.
6. If a tracking issue exists, add `Closes #<issue-number>`.
7. If a QA issue was created for validation, add `QA: #<qa-issue-number>` after
   Closes.

## Advanced notes

- Use the subject to summarize the user-visible change.
- Keep technical details in the body; include links to docs if needed.
- Trailers are parsed by automation (CI/release notes); keep exact form:
  `Closes #12`, `QA: #45`.
- For examples, see `EXAMPLES.md` in this skill directory.
