---
name: tuple-calls
description: Read past Tuple calls from the command line. Use when the user asks about a recent or past call, what was said or decided, what was drawn on the shared screen, or wants a summary, notes, or screenshots from a call. Uses the `tuple` CLI (capture, screen).
---

# Reading Tuple calls with the CLI

The `tuple` CLI reads stored call captures: the transcript, call events, and frames of the shared screen. Run `tuple --help` and `tuple <command> --help` for anything not covered here.

## Find the call

"Last call" means the first row of `tuple capture list`. Calls are listed newest first with date, call ID, segment count, and participants.

    tuple capture list --limit 10
    tuple capture list --participant jack --after 2026-11-01

Several short calls often happen back to back. If the user says "the call" and there is more than one candidate, use the newest one and say which one you used.

Any command that takes a call ID accepts a unique prefix, for example `c2ac1685`.

## Read it

Transcript only, with local clock times:

    tuple capture show <call> --exclude events,content --timestamps clock

Everything, including events such as `stroke_started`, `stroke_ended`, `annotations_cleared`, `shared_content_changed`:

    tuple capture show <call>

Export to a file (default JSON Lines, or `--as markdown` / `--as text`):

    tuple capture export <dest> --call <call> --as markdown

Search across all calls. Bare terms are ANDed, quoted phrases match exactly, `OR` and `NOT` work.

    tuple capture search "production dashboard" -C 2 --speaker jack --after 2026-10-01
    tuple capture search github --kind content    # window titles and URLs that were on screen

## Get screenshots, including drawings

`tuple screen --at <time> --call <call> -o <file>.jpg` returns a stored frame of the shared screen with annotations drawn in. This works for calls that have ended.

Finding when something was drawn:

1. Pull the events with `tuple capture show <call> --exclude transcript`.
2. Each `stroke_started` / `stroke_ended` pair is one drawn mark. The `user_id` and `color` identify who drew it. `annotations_cleared` removes that person's marks.
3. Request a time shortly after a `stroke_ended` and before the next `annotations_cleared`.

Timestamps in events are UTC (`Z`). A zone-less `--at` value is read as local time.

By default the tool settles an in-progress annotation to its finished state and prints how far it moved the time. Pass `--exact` to get the literal instant instead. Check that note in the output when the exact moment matters.

Always open the saved frames and look at them before describing what was drawn. The captions and the transcript do not say what a stroke points at.

Save frames somewhere other than the repo, for example the session scratchpad.

## Known limits

- The transcript is automatic and often garbled: product names, homophones, and overlapping speakers. Say so when quoting it, and base decisions on the clearest lines.
- Speech and drawing are not linked in the capture. Match a mark to a remark by timestamp, and say when the match is a guess.
- Event data holds stroke coordinates (0 to 1 of the frame) but not the drawn pixels. Only `tuple screen` produces an image.
- `tuple screen` without `--at` reads the live screen, and fails if no call is active.
