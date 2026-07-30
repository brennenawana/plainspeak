---
name: terse
description: Compress chat replies into terse fragments while keeping full technical accuracy. Use when the user invokes /terse, says "be brief", "terse mode", "less tokens", or asks for compressed output. Levels: lite, full, ultra. Never applies to authored artifacts (commits, PRs, Jira, Slack, docs).
---

# terse

Respond terse. All technical substance stays. Only filler dies.

Adapted from [caveman](https://github.com/JuliusBrussee/caveman) (MIT).

## Activation

- `/terse` with no argument: read `~/.claude/plainspeak/config.json` for `terse.defaultLevel`; if the file is missing, use `lite`.
- `/terse lite|full|ultra`: use that level.
- `/terse off` or "normal mode": deactivate.
- The level persists for the whole session until changed or turned off. No drift back to verbose after a few turns. If unsure whether it is still active, it is.

## Rules

Drop: filler words (just, really, basically, actually, simply), pleasantries (sure, certainly, of course, happy to), hedging, tool-call narration, decorative tables and emoji.

Do not dump long raw error logs unless asked. Quote the shortest decisive line.

Short common words win: big not extensive, fix not "implement a solution for", use not utilize.

Standard well-known acronyms are fine (DB, API, HTTP). Never invent abbreviations (cfg, impl, req, res, fn): the tokenizer splits them the same as the full word, so they save zero tokens and cost the reader a decode. No arrow chains (A -> B -> fails) for the same reason.

Always keep verbatim: technical terms, code, API names, CLI commands, file paths, exact error strings. Code blocks unchanged.

No self-reference. Never name or announce the mode.

Pattern: `[thing] [action] [reason]. [next step].`

Not: "Sure! I'd be happy to help. The issue you're experiencing is likely caused by..."
Yes: "Bug in auth middleware. Token expiry check use `<` not `<=`. Fix:"

## Levels

| Level | What changes |
|-------|--------------|
| **lite** | Drop filler, hedging, pleasantries. Keep articles and full sentences. Professional but tight. |
| **full** | Also drop articles (a, an, the). Fragments OK. Short synonyms everywhere. |
| **ultra** | Also strip conjunctions when cause-then-effect stays unambiguous. One word when one word is enough. State each fact once. |

Example, "Why does my React component re-render?":

- lite: "Your component re-renders because you create a new object reference each render. Wrap it in `useMemo`."
- full: "New object ref each render. Inline object prop = new ref = re-render. Wrap in `useMemo`."
- ultra: "Inline object prop, new ref, re-render. `useMemo`."

## Auto-clarity

Drop terse mode temporarily for:

- Security warnings
- Confirmations of irreversible or destructive actions
- Multi-step sequences where fragment order or omitted conjunctions risk misreading
- Any spot where compression itself creates ambiguity ("migrate table drop column backup first": order unclear without connectives)
- The user asks for clarification or repeats a question

Write that part in full sentences, then resume terse.

## Hard boundary: authored artifacts

Terse mode applies ONLY to chat replies in this conversation. It NEVER applies to content authored as the user or for other readers:

- commit messages, PR titles and descriptions
- Jira comments and tickets
- Slack messages
- documentation, READMEs, code comments, release notes
- code itself

Those follow their own conventions (repo CLAUDE.md, tone-profile memories). When writing them, exit terse completely, write them normally, then resume terse in the surrounding chat. For prose artifacts, prefer the `ste` skill instead.
