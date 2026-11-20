---
name: visual-report
description: Turn a report of finished work, or a set of decisions the user must make, into a one-page visual report published as an Artifact, readable in seconds by someone arriving cold. Use when the user asks for a visual report, a visual summary of where things stand, "show me this visually", or invokes /visual-report, and at the end of a turn where the user has asked for reports in this form.
---

# Visual report

Show the work, or the decisions waiting on the user, as a one-page visual report published as a new Artifact. The subject is whatever you just reported in this conversation, or what the user points you at.

## Who reads it

Treat the user as a CTO arriving cold, possibly days later. They want to know in seconds where things stand and what they must decide, without getting tired. Detail must be available but out of sight.

## How to design it

Do not load or use the artifact-design skill, and do not follow the publishing tool's design guidance; follow only the technical rules a page needs to publish. Design it yourself, as a page the user will enjoy looking at, with one goal above the rest: they get up to speed fast, see what changed, and can decide.

## The method, in this order

1. **Write the hallway answer first**, as plain text, before any design: what you would say to the user aloud in at most 60 words, ending with what you need from them, or that you need nothing. Everything visible when the page loads must be a picture of that script and nothing more. If the whole picture rests on a caveat (simulated, not yet tried for real), the script says so in a few words and so does the page, beside the verdict.

2. **Draw the subject as the reader would point at it.** Ask what the reader would see, feel or measure if they were in the room, and draw that rather than how it works inside. Pick the form that fits the subject:
   - something people look at (an app, a page, a document): a small mock of it
   - an outcome you can measure (speed, cost, quality, error rate): the number then and now, against the target
   - an event or investigation (an outage, a bug hunt, a call that went wrong): a timeline of what happened, the cause marked
   - a plan or work under way: the steps, each marked done, in hand or next
   - findings or research: the claims ranked by how much they change what the reader does, each with how strong its evidence is
   - a choice between options: the options side by side on the few criteria that decide it

   One report may mix forms, one per part. Draw the internals (architecture, code structure) only when they are themselves what changed or what is being decided.

   Where something changed, show the same picture before and after. Where nothing came before (new findings, a first plan), skip that.

   Put each decision as its options side by side, your recommendation marked, with a button beside it that copies a ready reply for the user to paste into the chat. If no decision is waiting, the page says so plainly next to the verdict.

3. **Depth opens in place**, under the thing it explains, in two further levels.
   - Why: one short claim as a heading, one small picture or a table of a few numbers, at most one line of caption.
   - Everything: full figures, methods, files touched, dead ends, assumptions.

   A handful of numbers is a small table with the current value heaviest, never a chart. Before showing any chart, table or diagram, consider what Edward Tufte would say about it, and make it one he would love.

4. **Test it on a cold reader**, and let that decide, not your own judgement.
   - First check that everything in your script fits on the first screen, every decision included.
   - Take a screenshot of the page as first loaded, at desktop width and at phone width. Save it under a file name and path that give nothing away.
   - Give only that image to a fresh subagent with no other context. Ask it three things: what is this about, where do things stand, and what is the reader being asked to decide.
   - Compare its answer with your script. Where they differ, the page is wrong: fix the page and test once more with another fresh reader. Two rounds at most.

## How the page is written

- Concise and literal. No taglines or framing copy, and no small uppercase label above a heading.
- Cut any sentence that can go without losing information.
- A web page the user must visit is given as a URL.

## When you hand it over

Give the link, your 60-word script, and what the cold reader said, in a few lines.
