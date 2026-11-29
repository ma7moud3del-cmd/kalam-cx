#!/usr/bin/env bash
# Site checks for kalam-cx. Run by Claude Code hooks, or by hand: bash .claude/hooks/check-site.sh
# Exit code 2 tells Claude Code to stop and fix the problem first.
#   (no argument)  full check: banned words + IMS data check
#   --on-commit    read the hook input; only run when the command is a git commit
#   --on-edit      read the hook input; only run the data check when an IMS data file was edited
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
mode="$1"; input=""; [ -n "$mode" ] && input="$(cat)"

if [ "$mode" = "--on-commit" ] && ! grep -q 'git commit' <<<"$input"; then exit 0; fi
if [ "$mode" = "--on-edit" ]; then
  grep -q 'ims-program/js/data/' <<<"$input" || exit 0
  out="$(cd ims-program && node tools/validate.js 2>&1)" || { echo "IMS data check failed after this edit:" >&2; echo "$out" | grep -v '^NOTE' >&2; exit 2; }
  exit 0
fi

fail=0
# 1. Words he asked us never to use
hits="$(grep -rnw -E 'Teleperformance|TOPS' --include='*.html' --include='*.js' --include='*.json' --include='*.md' ims-program strategy ops-projects 2>/dev/null | grep -v '/tools/')"
if [ -n "$hits" ]; then echo "Remove Teleperformance / TOPS references:" >&2; echo "$hits" | cut -c1-200 >&2; fail=1; fi
# 2. IMS program data check
out="$(cd ims-program && node tools/validate.js 2>&1)" || { echo "IMS data check failed:" >&2; echo "$out" | grep -v '^NOTE' >&2; fail=1; }

[ $fail -eq 0 ] && { echo "Site checks passed"; exit 0; } || exit 2
