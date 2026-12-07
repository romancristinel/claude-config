---
name: hp-claim
description: Claim a healthpanel task on the shared board before building it, then push the log so the owner sees it. Use when Cristinel says "claim X on the board" or /hp-claim <task>.
argument-hint: <task>
---

# Claim a task on the healthpanel board

Task: $ARGUMENTS (if empty, ask which task).

Log repository: `/var/www/html/niretis/healthpanel-log`. Code repository: `/var/www/html/niretis/panel`.

1. `git -C <log> pull --ff-only`.
2. Read `BOARD.md`. If anyone else already has this task, or something overlapping, under **In progress**,
   or an open pull request covers it, stop and tell Cristinel. Don't claim it.
3. Choose a branch name `cristi/<short-kebab-topic>`.
4. Edit `BOARD.md`:
   - Under **In progress**, add `- <topic> — Cristinel, since <YYYY-MM-DD> (cristi/<topic>)`, replacing
     `_(nothing claimed)_` if it's there.
   - If the task was listed under **Next**, remove it there.
   - Change nothing else.
5. Commit with `board: Cristinel claims <topic>` and `git push` to `main`. If the push is rejected, pull with
   rebase and retry once. If it still fails, report the error.
6. Offer to create the branch in the code repository from an up-to-date `origin/main-wbi98q`. Only create
   it if Cristinel says yes.

Never put health data, secrets or email addresses in the board.
