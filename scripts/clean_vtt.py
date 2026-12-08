"""Clean a YouTube .vtt caption file into plain text.

Usage: py -3.11 scripts\\clean_vtt.py path\\to\\file.vtt

Strips the WEBVTT header, timestamps, cue numbers and <tags>.
Auto captions repeat lines as they roll, so a line is skipped if it
matches any of the previous 3 kept lines.
Writes transcript.txt next to the .vtt and prints the word count.
"""

import html
import re
import sys
from pathlib import Path

HEADER_PREFIXES = ("WEBVTT", "Kind:", "Language:", "NOTE", "STYLE", "REGION")
TAG_RE = re.compile(r"<[^>]+>")
CUE_NUMBER_RE = re.compile(r"^\d+$")
LOOKBACK = 3


def clean_lines(raw_lines):
    """Return the kept caption lines, in order, without repeats."""
    kept = []
    for raw in raw_lines:
        line = raw.strip()
        if not line:
            continue
        if line.startswith(HEADER_PREFIXES):
            continue
        if "-->" in line:  # timestamp line
            continue
        if CUE_NUMBER_RE.match(line):
            continue
        line = html.unescape(TAG_RE.sub("", line)).strip()
        line = re.sub(r"\s+", " ", line)
        if not line:
            continue
        if line in kept[-LOOKBACK:]:
            continue
        kept.append(line)
    return kept


def main():
    if len(sys.argv) != 2:
        print("Usage: py -3.11 scripts\\clean_vtt.py <file.vtt>", file=sys.stderr)
        return 2

    vtt_path = Path(sys.argv[1])
    if not vtt_path.is_file():
        print(f"Not found: {vtt_path}", file=sys.stderr)
        return 1

    text = vtt_path.read_text(encoding="utf-8-sig", errors="replace")
    kept = clean_lines(text.splitlines())

    out_path = vtt_path.parent / "transcript.txt"
    out_path.write_text("\n".join(kept) + "\n", encoding="utf-8")

    word_count = sum(len(line.split()) for line in kept)
    print(f"Wrote {out_path} ({word_count} words)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
