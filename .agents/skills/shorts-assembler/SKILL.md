---
name: shorts-assembler
description: Use when a part has shots.json, its Codex images and the voiceover, and needs to be built and rendered into a 1080x1920 MP4 with HyperFrames (pipeline step 5, second half). Owner is Claude Code.
---

# shorts-assembler

Version 0, draft: update after the first approval.

Builds and renders one part's video.

## Steps
1. Check shots.json, images\ (every image shot has its file), voiceover.wav and words.json exist. If not, stop and hand off.
2. Read AGENTS.md (Video spec), brand\style.md, brand\lessons.md.
3. Build the composition in parts\NN\video\ with HyperFrames: 1080x1920, 30 fps. Image shots get slow camera moves; cards, diagrams and kinetic text in the book's accent colour.
4. Captions 1-3 words from words.json, outside the bottom 20% and the right edge. "Part N/T" tag top-left. End card with the next part's title from series-plan.md.
5. Audio: voiceover on top; music from brand\music ducked under the voice; sfx from brand\sfx. Mix to about -14 LUFS, AAC 48 kHz.
6. Render to parts\NN\renders\vN.mp4 (H.264). Duration 140-160 s, hard limit 175 s.
7. Run scripts\check_render.ps1 -Path parts\NN\renders\vN.mp4. It must PASS. Then use /watch on the render.
8. Log every outside asset in credits.md. Update handoff.md (For: User) and the STATUS.md row (in-review).

## Checks
- check_render.ps1 passes; no caption under the bottom 20% or at the right edge.
- Visual change every 2-4 s; no copyrighted music.
