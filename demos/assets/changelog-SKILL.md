---
name: changelog
description: Write CHANGELOG.md entries for recent changes. Use after a fix or feature, or when asked to update the changelog.
---

1. Find what changed: `git status`, `git diff`, and recent commits with `git log --oneline -10`.
2. Add one entry per change under `## Unreleased` in CHANGELOG.md.
3. Format: `- [Fix|Feature] One user-facing sentence. (#issue if known)`
4. Past tense. No file names or internal jargon.
