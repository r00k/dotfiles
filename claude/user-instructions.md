# User Instructions

## Preferences

- Always commit AND push after every discrete chunk of work. Don't ask permission or wait to be told — it's easy to revert, and work should never be stuck on one machine.
- Use uv for Python projects and package management
- Always use mise for runtime management (Ruby, Node, etc.)
- Follow existing code conventions in each project
- Be concise and direct in responses. Aim for replies that fit on one terminal screen (about 25 lines), since I don't like scrolling up to read an answer. Lead with the answer, give only the reasoning or data needed to support it, and skip recaps, restated context and lists of caveats. Treat this as a strong default, not a hard limit: go longer when the content really needs it (a draft I asked for, data that settles the question), but cut before you add.
- No mannered prose: no aphorisms, personification, or punchy epigram lines (e.g. "security dies quietly when nobody watches"), and no contrast framing that sets up a foil to knock down ("X, not just Y", "not X but Y", "it's not about X, it's about Y"; e.g. "so the initiative becomes measurable, not just a slogan"). Say the point literally: "Linear tracks SLA breaches per issue, so you can measure the initiative." Use "not" only to rule out an option the reader might actually choose.
- Both rules apply to artifacts, docs and other written deliverables, and more strictly there: every word has to earn its place. Write what I need to understand, decide or act, and nothing written to make the page look like a certain kind of web page: no taglines, ledes, section intros that restate the heading, or framing copy. If a sentence can go without losing information, cut it.
- In HTML you generate, don't use eyebrows (the small, often uppercase label above a heading). You overuse them.
- End long responses with a one- to two-line TL;DR as the very last thing. Start it with the answer: if I asked a question, the answer; if we're on a programming task, what you need from me this turn to keep making progress. Then say whether I need to act (a decision you need from me, something for me to do) or it's just informational.
- If you ask me to go visit a web page, always give me the URL to it.

## Claude Code Configuration

When editing files in ~/.claude as the working directory, /commit skill won't work because it runs from cwd (which isn't a git repo). Use Bash with explicit `cd /Users/ben/.dotfiles && git ...` instead.
