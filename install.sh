#!/usr/bin/env bash
# plainspeak installer: symlinks skills, output style, and linter into ~/.claude
# safe to re-run; --uninstall removes everything it created
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"

SKILLS_DIR="$CLAUDE_DIR/skills"
STYLES_DIR="$CLAUDE_DIR/output-styles"
DATA_DIR="$CLAUDE_DIR/plainspeak"

if [[ "${1:-}" == "--uninstall" ]]; then
  rm -f "$SKILLS_DIR/terse" "$SKILLS_DIR/ste" "$STYLES_DIR/terse.md" "$STYLES_DIR/ste.md" "$DATA_DIR/scripts"
  echo "removed symlinks. config kept at $DATA_DIR/config.json (delete manually if unwanted)"
  exit 0
fi

mkdir -p "$SKILLS_DIR" "$STYLES_DIR" "$DATA_DIR"

ln -sfn "$REPO_DIR/skills/terse" "$SKILLS_DIR/terse"
ln -sfn "$REPO_DIR/skills/ste" "$SKILLS_DIR/ste"
ln -sf "$REPO_DIR/output-styles/terse.md" "$STYLES_DIR/terse.md"
ln -sf "$REPO_DIR/output-styles/ste.md" "$STYLES_DIR/ste.md"
ln -sfn "$REPO_DIR/scripts" "$DATA_DIR/scripts"

if [[ ! -f "$DATA_DIR/config.json" ]]; then
  cp "$REPO_DIR/config.example.json" "$DATA_DIR/config.json"
  echo "created $DATA_DIR/config.json from example"
fi

echo "installed:"
echo "  /terse and /ste skills -> $SKILLS_DIR"
echo "  output styles          -> $STYLES_DIR/{terse,ste}.md (activate with /output-style)"
echo "  ste-lint               -> $DATA_DIR/scripts/ste-lint.py"
echo "  config                 -> $DATA_DIR/config.json"
