#!/usr/bin/env bash
# Blocks commits containing private/internal references.
# Patterns live in a git-ignored local file so they never enter the repo itself.
# Usage: scripts/sanitize-check.sh
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

PATTERN_FILE=".sanitize-patterns.local"
if [[ ! -f "$PATTERN_FILE" ]]; then
  echo "✗ $PATTERN_FILE not found — create it (one extended-regex per line, git-ignored)." >&2
  exit 1
fi

# Only scan files git would publish (tracked / staged), never local-only files.
if git ls-files -z --cached --others --exclude-standard \
    | xargs -0 grep -InE -f "$PATTERN_FILE" -- 2>/dev/null; then
  echo ""
  echo "✗ sanitize-check FAILED — remove the matches above before committing." >&2
  exit 1
fi

echo "✓ sanitize-check passed"
