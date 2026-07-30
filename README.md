# plainspeak

Two writing modes for Claude Code, one repo.

- **terse**: compressed chat replies. Fragments, no filler, full technical accuracy. For reading answers faster and spending fewer output tokens.
- **ste**: ASD-STE100 Simplified Technical English for authored prose (docs, PR descriptions, error messages, release notes). For removing AI slop from things other people read. Verified by a deterministic linter, not vibes.

The two never overlap: terse is chat-only and hard-banned from authored artifacts, the `/ste` skill is artifact-only. The `ste` output style is the exception: it applies the flavored STE ruleset to chat replies for sessions where you want precision over compression. Terse and STE are mutually exclusive (terse drops articles, STE mandates them), so pick one per session.

## Install

```bash
git clone https://github.com/brennenawana/plainspeak.git
cd plainspeak && ./install.sh
```

Symlinks into `~/.claude/` (skills, output style, linter) and creates `~/.claude/plainspeak/config.json` from the example. Re-run after `git pull` is a no-op. `./install.sh --uninstall` removes the symlinks.

## Use

| Command | What it does |
|---|---|
| `/terse` | Compress replies for the session at the configured default level |
| `/terse lite\|full\|ultra` | Pick the compression level |
| `/terse off` | Back to normal |
| `/output-style terse` | Persistent terse mode (survives without re-invoking the skill) |
| `/output-style ste` | Persistent STE-flavored replies: plain and precise, clarity over compression |
| `/ste <file>` | Rewrite a prose file into Simplified Technical English, lint before and after, report the delta |
| `/ste strict <target>` | Full STE: procedures, runbooks, error messages |
| `/ste flavored <target>` | Relaxed dictionary for READMEs and PR text (default) |

Lint anything by hand:

```bash
python3 scripts/ste-lint.py your-draft.md
```

Score is violations per 100 words. Lower is cleaner. The delta between two drafts is the signal.

## Levels (terse)

| Level | Example |
|---|---|
| normal | You should wrap the object in `useMemo`, since a new reference is created on every render. |
| lite | Your component re-renders because you create a new object reference each render. Wrap it in `useMemo`. |
| full | New object ref each render. Inline object prop = new ref = re-render. Wrap in `useMemo`. |
| ultra | Inline object prop, new ref, re-render. `useMemo`. |

## Config

`~/.claude/plainspeak/config.json`:

```json
{
  "terse": { "defaultLevel": "lite" },
  "ste": { "defaultMode": "flavored", "lintThreshold": 2.0 }
}
```

- `terse.defaultLevel`: level used by bare `/terse` (lite, full, ultra)
- `ste.defaultMode`: mode used when none is given (strict, flavored)
- `ste.lintThreshold`: max acceptable violations per 100 words after a rewrite; above it the skill keeps fixing

## Honest numbers

- Terse shrinks output tokens only. Input and reasoning tokens are untouched, and the skill text itself costs input tokens per turn. On already-terse workloads net savings can be negative. The real win is reading speed.
- The STE linter covers the mechanical subset of ASD-STE100 (sentence length, passive voice, banned words, nominalizations, semicolons, dashes). It cannot certify full STE and it cannot make a hollow paragraph true.

## Credits

- Terse mode is adapted from [caveman](https://github.com/JuliusBrussee/caveman) by Julius Brussee (MIT). The ecosystem (installer, stats, hooks, MCP middleware) is intentionally not vendored, only the core style rules.
- The STE skill and `scripts/ste-lint.py` come from the "cure for AI slop" kit in [woosal1337/blog](https://github.com/woosal1337/blog) by Ege Chelebi (code MIT). The linter is vendored verbatim; the skill is adapted (local dash ban, config wiring).
- The underlying standard is ASD-STE100, free from [asd-ste100.org](https://asd-ste100.org).

## License

MIT. See [LICENSE](LICENSE).
