---
name: visual-director
description: Use when a part has an approved script.md and the user's voiceover.wav with words.json, and shots.json plus Codex image prompts are needed (pipeline step 5, first half). Owner is Claude Code.
---

# visual-director

Version 0, draft: update after the first approval.

Turns the script and word timings into a shot list and image prompts.

## Steps
1. Check Gate B: script.md has status: approved. Check voiceover.wav and words.json exist. If not, stop and tell the user.
2. Read AGENTS.md, brand\style.md, brand\lessons.md, script.md and words.json.
3. Cut the timeline into shots of 2-4 s, aligned to word timings and beat boundaries. Use templates\part\shots.json as the field format: start, end, type (image|card|text|diagram), visual, prompt, caption, sfx.
4. Use 20-30 shots of type image. Fill the rest with camera moves on existing images, quote cards, diagrams and kinetic text.
5. Write each image prompt as a concrete scene, then append the Codex style line from brand\style.md. No book covers, logos, text or real people's likenesses.
6. Captions 1-3 words from words.json. Mark sfx only from brand\sfx or other licence-free sources.
7. Save parts\NN\shots.json. Ask Codex for the images with the command in docs\AGENT-COMMANDS.md. Never generate images yourself.
8. Update handoff.md (For: Codex) and the STATUS.md row (building).

## Checks
- No gap or overlap between shots; last shot ends at the voiceover end plus the end card.
- 20-30 image shots; every shot 2-4 s.
