#!/usr/bin/env bash
# Založí nový den ze šablony a (pokud je nastavená AOC_SESSION) stáhne vstup.
set -euo pipefail
cd "$(dirname "$0")/.."

day="${1:?použití: make new DAY=1}"
day=$((10#$day))
dir=$(printf "day%02d" "$day")
year="${AOC_YEAR:-2026}"

[ -f .env ] && set -a && . ./.env && set +a

if [ -d "$dir" ]; then
  echo "$dir už existuje"
else
  cp -r template "$dir"
  echo "Vytvořeno $dir/"
fi

if [ -f "$dir/input.txt" ]; then
  echo "input.txt už existuje"
elif [ -n "${AOC_SESSION:-}" ]; then
  curl -fsS -A "${AOC_USER_AGENT:-advent-of-code-go-template}" \
    -b "session=${AOC_SESSION}" \
    "https://adventofcode.com/${year}/day/${day}/input" -o "$dir/input.txt"
  echo "Staženo $dir/input.txt"
else
  echo "AOC_SESSION není nastavená – vstup vlož ručně do $dir/input.txt"
fi
