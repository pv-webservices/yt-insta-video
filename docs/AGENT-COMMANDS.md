# Agent commands

Run these in PowerShell from `F:\Project\yt-insta-video`. Prompts are in single quotes so PowerShell does not expand `$imagegen` or other `$` text. Replace `<slug>` and `NN` before running. After handing off, record it in the part's `handoff.md`.

> **Note (`codex-cli 0.174.0`):** `codex exec --full-auto` was removed; use `--approve-for-me` (which uses the `workspace-write` sandbox) and pipe the prompt via stdin (`-`) so non-interactive runners do not hang waiting for stdin EOF.

## Claude or Antigravity asks Codex for images

```powershell
'Read AGENTS.md and brand\style.md. Open books\<slug>\parts\NN\shots.json. For every shot with type "image", use $imagegen to make one 1024x1536 image from its "prompt" field plus the Codex style line in brand\style.md. Save each as books\<slug>\parts\NN\images\<start>.png using the shot start time. No text, logos, book covers or real people. Then update handoff.md (For: Claude) and the STATUS.md row.' | codex exec --approve-for-me -
```

## Asking Codex for a script draft

```powershell
'Read AGENTS.md, brand\voice.md, brand\lessons.md and .agents\skills\short-script-writer\SKILL.md. Write books\<slug>\parts\NN\script.md for the part in books\<slug>\series-plan.md, from the ideas in books\<slug>\source\transcript.txt in our own words. Follow the Script spec. Leave status: draft. Then update handoff.md (For: Claude) and the STATUS.md row.' | codex exec --approve-for-me -
```

## Codex or Antigravity asks Claude for a review

```powershell
claude -p 'Read AGENTS.md. Review and fact-check books\<slug>\parts\NN\script.md against the Script spec and books\<slug>\source\transcript.txt. Check word count, beat timings, hook length, cliffhanger, and that no sentence matches the transcript word for word. Fix what you can, set status: in-review, list the changes in handoff.md (For: User), and update the STATUS.md row.'
```

## Running scripts\new_book.ps1

```powershell
.\scripts\new_book.ps1 -Slug 'atomic-habits' -Title 'Atomic Habits' -Url 'https://www.youtube.com/watch?v=XXXXXXXXXXX' -Parts 20
```

If scripts are blocked, run once per session: `Set-ExecutionPolicy -Scope Process Bypass`
