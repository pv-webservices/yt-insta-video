---
name: short-script-writer
description: Use when one part of an approved series plan (Gate A passed) needs its script.md written or rewritten (pipeline step 3, before Gate B). Owner is Codex; Claude Code reviews.
---

# short-script-writer

Version 0, draft: update after the first approval.

Writes one part's script.md to the Script spec in AGENTS.md.

## Steps
1. Check Gate A: the first line of books\<slug>\series-plan.md is APPROVED. If not, stop and tell the user.
2. Read AGENTS.md, brand\voice.md, brand\lessons.md, the part's row in series-plan.md, and the matching ideas in source\transcript.txt.
3. Write 3 hook options (max 12 words each: a claim, question or surprise). Score them with /yt-script if it is installed; otherwise score 1-10 for curiosity, clarity and fit. Keep the best; list the other two at the end of handoff.md.
4. Fill parts\NN\script.md from the template, one section per beat: Hook, Setup, Point 1, Re-hook, Point 2, Re-hook, Takeaway, Cliffhanger.
5. 350-400 words in our own words. No sentence may match transcript.txt word for word. Short quotes only, with the author named.
6. The Cliffhanger (last 8-10 s) names what the next part reveals, matching series-plan.md.
7. Set word_count in the front matter. Leave status: draft (Codex) or set status: in-review (after Claude's review). Never write approved.
8. Update handoff.md (For: Claude for review, or User for Gate B) and the STATUS.md row (script-draft).

## Checks
- Word count 350-400. Hook max 12 words. No banned openers from brand\voice.md.
- Read aloud at a natural pace it lands near 150 s.
