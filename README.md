# yt-insta-video

English YouTube Shorts and Instagram Reels about all-time bestselling books.
Each book becomes a series of 12-30 parts; each part is one 9:16 video of about 2.5 minutes
(2:20-2:40, never over 2:55) with a hook and a cliffhanger to the next part.

Three AI agents share this folder. You record every voiceover and approve at three gates.

- **Antigravity**: book setup, transcripts, batch jobs, Git commits, STATUS.md upkeep.
- **Codex**: series plans, scripts, titles, descriptions, and all images.
- **Claude Code**: script review, shots.json, video build, audio mix, render, revisions.

The full rules live in `AGENTS.md`. The 8 steps are in `docs/PIPELINE.md`.

## Folder map

```
AGENTS.md          shared rules for all agents (source of truth)
CLAUDE.md          points Claude Code to AGENTS.md
STATUS.md          board of every book and part
.agents/skills/    all skills (one copy)
.claude/skills     junction to .agents/skills
brand/             style.md, voice.md, lessons.md, fonts, logo, music, sfx
books/<slug>/      source/, series-plan.md, parts/NN/
docs/              PIPELINE.md, AGENT-COMMANDS.md
scripts/           new_book.ps1, clean_vtt.py, check_render.ps1, check_setup.ps1
templates/         series-plan.md, part/ (copied into every part)
```

## The 3 gates (only you write these)

- **Gate A**: first line of `books/<slug>/series-plan.md` is `APPROVED`.
- **Gate B**: `script.md` front matter has `status: approved`.
- **Gate C**: `review.md` has a line `APPROVED vN`. Then `renders/vN.mp4` is copied to `renders/final.mp4`.

## Starting each agent here

Open PowerShell in `F:\Project\yt-insta-video`, then:

- **Claude Code**: run `claude`
- **Codex**: run `codex`
- **Antigravity**: File > Open Folder > choose this folder, then use the agent panel.

## First book

```powershell
.\scripts\new_book.ps1 -Slug atomic-habits -Title "Atomic Habits" -Url "https://..." -Parts 20
```

Check your tools any time with `.\scripts\check_setup.ps1`.

After a fresh clone, recreate the skills link:
`New-Item -ItemType Junction -Path .claude\skills -Target "$PWD\.agents\skills"`
