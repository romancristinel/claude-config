---
name: hp-start
description: Start a healthpanel working session. Pull the code and the shared log, then summarise what changed, the board, and open pull requests. Use when Cristinel says "read the healthpanel log", "what changed", or starts a day on healthpanel.
---

# Start of a healthpanel session

Paths: code `/var/www/html/niretis/panel`, log `/var/www/html/niretis/healthpanel-log`.

1. Update both repositories without touching local work:
   - Log: `git -C <log> pull --ff-only`.
   - Code: `git -C <code> fetch origin --prune`. If the current branch is `main-wbi98q` and clean,
     `git pull --ff-only`. Otherwise, report how far the branch is behind `origin/main-wbi98q`.
2. Read the log as its `CLAUDE.md` says: `BOARD.md`, the two most recent files in `days/`, and
   `STATE.md`. Also skim recent `DECISIONS.md` entries.
3. Find what's newer than the latest log entry: `git log origin/main-wbi98q` since that date, any other
   remote branches (`git branch -r`), and open pull requests (`~/.local/bin/gh pr list -R aurcza/healthpanel` if `gh` is
   available; otherwise say they couldn't be checked).
4. Reply briefly:
   - **What changed** since Cristinel's last entry, newest first, with the reason when the log gives one.
   - **Board:** what's in progress and by whom, what's next and unclaimed, and any open questions
     addressed to Cristinel.
   - **Open pull requests** and their state.
   - **Cristinel's own branches**: any `cristi/*` branch, its state, and whether it needs a rebase.
   - At most one suggestion for what to pick up next.
5. Don't claim anything or change any files. Claiming is `/hp-claim`.
