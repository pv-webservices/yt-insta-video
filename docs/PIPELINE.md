# Pipeline: the 8 steps

Every step follows AGENTS.md. Paths are relative to `books\<slug>\`. `NN` is the part number (01, 02, ...).

## 1. User gives the URL
- Owner: User
- Input: a YouTube URL (book summary or talk), book title, number of parts (12-30)
- Output: a request to Antigravity to set up the book
- Skill: none

## 2. Fetch + split (Gate A)
- Owner: Antigravity (fetch), then Codex (split)
- Input: the URL
- Output: `source\source-url.txt`, `source\*.vtt`, `source\transcript.txt` (via `scripts\new_book.ps1`), then `series-plan.md`, STATUS.md rows
- Skill: series-planner
- Gate A: the user writes `APPROVED` as the first line of `series-plan.md`.

## 3. Script (Gate B)
- Owner: Codex (draft), Claude Code (review and fact-check)
- Input: `series-plan.md`, `source\transcript.txt`, `brand\voice.md`, `brand\lessons.md`
- Output: `parts\NN\script.md` (status: draft, then in-review)
- Skill: short-script-writer
- Gate B: the user sets `status: approved` in the script front matter.

## 4. User voiceover
- Owner: User
- Input: approved `parts\NN\script.md`
- Output: `parts\NN\voiceover.wav`; then `parts\NN\words.json` (word timings, made by Claude Code with whisper)
- Skill: none

## 5. Build
- Owner: Claude Code (build), Codex (images)
- Input: `script.md`, `voiceover.wav`, `words.json`, `brand\style.md`, `brand\music`, `brand\sfx`
- Output: `parts\NN\shots.json`, `parts\NN\images\`, `parts\NN\video\`, `parts\NN\renders\v1.mp4`, `credits.md`
- Skills: visual-director (shots.json and image prompts), shorts-assembler (build and render)
- Every render passes `scripts\check_render.ps1` before the user sees it.

## 6. Review loop (Gate C)
- Owner: User (notes), Claude Code (fixes)
- Input: `parts\NN\renders\vN.mp4`, `parts\NN\review.md`
- Output: `renders\vN+1.mp4`, updated `review.md` (Fixed in column)
- Skill: review-fixer
- Gate C: the user writes `APPROVED vN` in `review.md`. Then copy `renders\vN.mp4` to `renders\final.mp4`.

## 7. Update skills
- Owner: the agent whose step was just approved
- Input: what was approved or rejected and why
- Output: updated `.agents\skills\<name>\SKILL.md`, one line per lesson in `brand\lessons.md`
- Skill: the matching skill

## 8. Handoffs
- Owner: every agent, at the end of every step
- Input: the finished step
- Output: `parts\NN\handoff.md` (Done / Next / For / Updated), the part's row in `STATUS.md`, a Git commit after each gate (Antigravity)
- Commands: `docs\AGENT-COMMANDS.md`
