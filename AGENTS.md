Skills live in one of two directories, and the difference is load-bearing:

- `skills/active/` — shipped. Installed by `link-skills.sh`, listed in the
  top-level `README.md`, and enumerated in `.claude-plugin/plugin.json`'s
  `skills` array.
- `skills/in-progress/` — unfinished. Not installed, not listed, not enumerated.
  Nothing outside that directory should reference these skills as though they
  were available.

Every skill in `skills/active/` must have a reference in the top-level
`README.md` and an entry in `.claude-plugin/plugin.json`. Each entry in the
`README.md` must link the skill name to its `SKILL.md`.

Moving a skill between the two directories means updating both `README.md` and
`.claude-plugin/plugin.json` in the same change.

## Agent skills

### Issue tracker

See `docs/agents/issue-tracker.md`.

### Triage labels

See `docs/agents/triage-labels.md`.

### Domain docs

See `docs/agents/domain.md`.
