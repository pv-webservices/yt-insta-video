# yt-insta-video: Book Shorts pipeline

Read this whole file before doing anything. Then read STATUS.md and the handoff.md of the part you are working on.

## Project
English YouTube Shorts and Instagram Reels about all-time bestselling books.
Each book = a series of 12-30 parts. Each part = one 9:16 video, 2:20-2:40, never over 2:55.
The user records every voiceover and is the only one who approves anything.
This project runs on Windows. Use PowerShell. Run Python as: py -3.11

## Who does what
- Antigravity: new book setup (scripts\new_book.ps1), fetching and cleaning transcripts, batch jobs, Git commits after each gate, STATUS.md upkeep, file housekeeping.
- Codex: series plans, scripts, hooks, titles, descriptions, and ALL image generation ($imagegen, 1024x1536).
- Claude Code: script review and fact-check, shots.json, the HyperFrames/Remotion build, audio mix, render, revisions.
If you are asked to do another agent's job, hand it off (see Handoffs) instead of doing it.

## Folders
- books\<slug>\source\ : research only (captions, transcript.txt, source-url.txt). Never publish it or copy its wording.
- books\<slug>\series-plan.md : the parts list.
- books\<slug>\parts\NN\ : one video. Files: script.md, voiceover.wav, words.json, shots.json, images\, video\, renders\, review.md, credits.md, handoff.md.
- templates\ : copy from here, never edit a book's files into templates.
- brand\ : style.md, voice.md, lessons.md. Read all three before any creative step.
- docs\ : PIPELINE.md (the 8 steps) and AGENT-COMMANDS.md (how to call each other).
- .agents\skills\ : every skill. .claude\skills is a junction to it.

## Gates (never skip; never write an approval yourself)
- Gate A: series-plan.md first line is APPROVED.
- Gate B: script.md front matter has status: approved.
- Gate C: review.md has a line APPROVED vN. Then copy renders\vN.mp4 to renders\final.mp4.
Agents may only write status: draft or status: in-review. Only the user writes approval lines.

## Script spec
- 350-400 words. Beats: Hook (0-3 s, max 12 words), Setup (to 15 s), Point 1 (to 55 s), Re-hook, Point 2 (to 100 s), Re-hook, Takeaway (to 140 s), Cliffhanger (last 8-10 s) naming what the next part reveals.
- Our own words from the book's ideas. No sentence may match source\transcript.txt word for word. Short book quotes only, with the author named.

## Video spec
- 1080x1920, 30 fps, H.264 MP4, AAC 48 kHz, about -14 LUFS. Duration 140-160 s, hard limit 175 s.
- Visual change every 2-4 s. Only 20-30 new images per video; the rest are camera moves, quote cards, diagrams, kinetic text.
- Captions 1-3 words, outside the bottom 20% and the right edge. "Part N/T" tag top-left. End card with the next part's title.
- Music and sound only from brand\music, brand\sfx, earshot or another licence-free source. Log every outside asset in credits.md. A Short over 1 minute with any copyright claim is blocked.
- No book covers, logos or real people's likenesses in generated images.
- Check every render with scripts\check_render.ps1 before showing it to the user.

## Handoffs
- When you finish a step: update handoff.md in the part folder (Done / Next / For: Antigravity|Codex|Claude|User), and update that part's row in STATUS.md.
- To give work to another agent, use the commands in docs\AGENT-COMMANDS.md, then record it in handoff.md.
- One agent edits a file at a time. If handoff.md says another agent is working on it, stop and tell the user.

## Skills
- After every approval, update the matching skill in .agents\skills with what worked, and add one line per lesson to brand\lessons.md.
- Read a skill's SKILL.md before using it.
