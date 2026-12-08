---
name: review-fixer
description: Use when the user has added notes to a part's review.md for a render and a new version is needed (pipeline step 6, the review loop before Gate C). Owner is Claude Code.
---

# review-fixer

Version 0, draft: update after the first approval.

Turns review notes into the next render version and logs what changed.

## Steps
1. Read AGENTS.md, brand\lessons.md, and parts\NN\review.md. Find notes with an empty "Fixed in" cell.
2. For each note, decide the change (shots.json, video composition, audio mix). If a note needs a new image, ask Codex (docs\AGENT-COMMANDS.md). If it needs a script or voiceover change, hand it to the user.
3. Make the changes and render the next version, renders\vN+1.mp4. Never overwrite an earlier version.
4. Run scripts\check_render.ps1 on the new render and /watch it.
5. Fill the "Fixed in" cell of each handled note with vN+1. Never write an APPROVED line.
6. Update handoff.md (Done: list of changes; For: User) and the STATUS.md row (in-review).
7. When the user writes APPROVED vN: copy renders\vN.mp4 to renders\final.mp4, set STATUS.md to approved, update the matching skills, and add one line per lesson to brand\lessons.md.
