#!/usr/bin/env bash
# Checks that AGENTS.md is identical to the part of PROMPT.md below the first '---' line.
set -euo pipefail

cd "$(dirname "$0")/.."

expected="$(awk 'found { print } /^---$/ && !found { found = 1 }' PROMPT.md | sed '1{/^$/d;}')"

if diff -u <(printf '%s\n' "$expected") AGENTS.md; then
  echo "OK: AGENTS.md matches PROMPT.md."
else
  echo "ERROR: AGENTS.md is out of sync with PROMPT.md. Copy the part of PROMPT.md below the '---' line into AGENTS.md." >&2
  exit 1
fi
