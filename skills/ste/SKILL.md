---
name: ste
description: Rewrite prose (docs, READMEs, PR descriptions, error messages, release notes, comments, never code) into ASD-STE100 Simplified Technical English to remove AI slop. Use when invoked as /ste, or when asked to make writing clear, plain, not sound like AI, or to write technical documentation that reads human. Modes: strict (procedures, error messages) and flavored (general prose). Verifies with scripts/ste-lint.py.
---

# ste

Write prose in ASD-STE100 Simplified Technical English. Applies to documentation, READMEs, pull-request text, error messages, release notes, and comments. Does not apply to code, identifiers, or command syntax. Not for marketing copy or anything that needs a voice: STE strips voice on purpose.

Adapted from the STE writing kit in [woosal1337/blog](https://github.com/woosal1337/blog) ("The cure for AI slop"). Spec: ASD-STE100, free at https://asd-ste100.org (copyrighted, do not paste it in full).

## Invocation

- `/ste <file>`: rewrite the file in place (lint before and after, report the score delta).
- `/ste <pasted text or description>`: return the rewritten text.
- `/ste strict <target>` or `/ste flavored <target>`: force a mode.
- No mode given: read `~/.claude/plainspeak/config.json` for `ste.defaultMode`; if missing, use `flavored`.

## Rules

WORDS
- One name for one thing. Do not call the same item by two different names.
- Use the short common word: start (not begin, commence, initiate), use (not utilize, leverage), help (not facilitate), make sure (not ensure), before (not prior to), after (not subsequent to), about (not regarding, concerning), get (not obtain, acquire), show (not demonstrate), also (not additionally, furthermore, moreover).
- Give each word one meaning.
- No marketing adjectives: seamless, robust, powerful, cutting-edge, effortless, world-class, next-generation, revolutionary.
- American spelling.

VERBS
- Active voice. "The parser reads the file", not "the file is read by the parser".
- Use a verb for an action. "Analyze the log", not "perform an analysis of the log".
- No stacked auxiliaries. Not "it is important to note that this may help to improve". Write "this improves X".
- No "-ing" main verb where a simple tense works.
- No phrasal verbs where a plain verb exists: start, not "spin up".

SENTENCES
- One instruction per sentence. Max 20 words (instruction), max 25 (descriptive).
- No contractions. Use articles: a, an, the, this, these.

PUNCTUATION
- No semicolons. Write two sentences.
- No em dashes or en dashes. Use a comma, a colon, or two sentences. (STE itself only bans the semicolon; the dash ban is a local hard rule.)

STRUCTURE
- One topic per paragraph, max six sentences.
- For steps, use a numbered vertical list, one action per item, imperative form.
- Put a condition before its command.

Write only the requested text. No preamble, no summary, no closing remarks.

## Modes

- **strict**: procedures, runbooks, safety text, error messages. Apply every rule and both length caps.
- **flavored**: general prose (READMEs, PR descriptions, docs). Apply the sentence, paragraph, active-voice, and no-phrasal-verb discipline. Relax the ~900-word dictionary lockdown so the text keeps enough range to read naturally.

## Verification

The linter is the decision layer. Run it, do not eyeball.

```bash
python3 ~/.claude/plainspeak/scripts/ste-lint.py <file>
```

Score is total violations per 100 words. Lower is cleaner.

Workflow for a file rewrite:

1. Lint the original. Record the score.
2. Rewrite under the rules above.
3. Lint the result.
4. Check the threshold: `ste.lintThreshold` in `~/.claude/plainspeak/config.json` (default 2.0). If the new score is above it, fix the reported violation categories and lint again.
5. Report both scores and the delta.

The linter covers the mechanical subset of STE, which is where the slop lives. Full STE also needs human judgment (the right technical noun, whether a sentence makes sense). The skill fixes the FORM of slop. It cannot make a hollow paragraph true.

## Self-lint (before returning any text)

1. Any sentence over 20 words? Split it.
2. Any semicolon, em dash, or en dash? Replace it.
3. Any contraction? Expand it.
4. Any passive voice with a known actor? Make it active.
5. Any "-ing" main verb, nominalization ("perform an analysis"), or phrasal verb ("spin up")? Replace with a plain verb.
6. Same thing named two ways? Pick one name.
