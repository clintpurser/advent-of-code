#!/usr/bin/env bash
# Download your puzzle input to lib/<year>/day<N>/input.txt.
# Usage: tool/fetch_input.sh <day> [year]   (year defaults to the current year)
#
# Needs your adventofcode.com session cookie, from either:
#   - the AOC_SESSION environment variable, or
#   - a .aoc_session file at the repo root (gitignored)
# Optional: AOC_USER_AGENT to identify yourself to the site.
set -euo pipefail
day="${1:?usage: tool/fetch_input.sh <day> [year]}"
year="${2:-$(date +%Y)}"
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/lib/$year/day$day/input.txt"

# Inputs never change, so only download once.
if [[ -s "$out" ]]; then
  echo "$out already has input, skipping download"
  exit 0
fi

token="${AOC_SESSION:-}"
if [[ -z "$token" && -f "$root/.aoc_session" ]]; then
  token="$(tr -d '[:space:]' < "$root/.aoc_session")"
fi
if [[ -z "$token" ]]; then
  echo "No session cookie: set AOC_SESSION or create $root/.aoc_session" >&2
  exit 1
fi

mkdir -p "$(dirname "$out")"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
# Send the cookie as a header on stdin so it doesn't show up in `ps`.
status="$(printf 'Cookie: session=%s\n' "$token" | curl -sS -H @- \
  -A "${AOC_USER_AGENT:-advent-of-code input fetcher (curl)}" \
  -o "$tmp" -w '%{http_code}' \
  "https://adventofcode.com/$year/day/$day/input")"

if [[ "$status" != "200" ]]; then
  echo "Download failed (HTTP $status): $(head -c 200 "$tmp")" >&2
  echo "The puzzle may not be unlocked yet, or your session cookie may have expired." >&2
  exit 1
fi
mv "$tmp" "$out"
trap - EXIT
echo "Saved $out ($(wc -l < "$out" | tr -d ' ') lines)"
