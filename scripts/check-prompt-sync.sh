#!/usr/bin/env bash
# Checks that CLAUDE.md is identical to the part of PROMPT.md below the first '---' line.
set -euo pipefail

cd "$(dirname "$0")/.."

expected="$(awk 'found { print } /^---$/ && !found { found = 1 }' PROMPT.md | sed '1{/^$/d;}')"

if diff -u <(printf '%s\n' "$expected") CLAUDE.md; then
  echo "OK: CLAUDE.md matches PROMPT.md."
else
  echo "ERROR: CLAUDE.md is out of sync with PROMPT.md. Copy the part of PROMPT.md below the '---' line into CLAUDE.md." >&2
  exit 1
fi
