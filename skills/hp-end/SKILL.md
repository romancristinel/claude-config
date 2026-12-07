---
name: hp-end
description: End a healthpanel working day by writing Cristinel's log entry, updating the board, decisions, state and map, then pushing the log. Use when Cristinel says "update the healthpanel log for today" or /hp-end.
---

# End of day: update the healthpanel log

Log repository: `/var/www/html/niretis/healthpanel-log`. Code repository: `/var/www/html/niretis/panel`.

**The log's own `CLAUDE.md` ("When asked to update the log") is the authority. Read it first and follow
it exactly.** This skill only adds Cristinel's specifics:

- Pull first: `git -C <log> pull --ff-only`. The owner may have written today.
- Day file: `days/<today>.md` from `days/TEMPLATE.md`. Cristinel's section is `## Cristinel (with Claude)`.
  If the file exists, add or extend only that section. Never edit the owner's section.
- Sources:
  - This session's conversation.
  - `git -C <code> log` of Cristinel's `cristi/*` branches since the last entry.
  - Pull requests Cristinel opened or that were merged (`~/.local/bin/gh pr list -R aurcza/healthpanel --state all`).
  - Commits by others since the last entry, if they relate to Cristinel's work.
- Board: move finished items to **Done** with today's date, keep unfinished claims under **In progress**
  with a short note, and add questions for the owner under **Questions for each other**.
- If `map/project.json` changes, run `python3 map/render.py --no-pdf` unless Playwright is installed. Don't
  publish the artifacts. Note in the entry that the map needs republishing by the owner.
- Before committing, show Cristinel a short summary of the entry and the files changed. Commit with
  `log: <YYYY-MM-DD> Cristinel` and push to `main`. If the push is rejected, pull with rebase and retry.
- Scan everything you write for health data, secrets, tokens, passwords and email addresses. None of
  these may appear in the log.
- If nothing happened today, say so and write nothing.
