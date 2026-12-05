#!/usr/bin/env bash
set -euo pipefail

output=$1
shift
test "$#" -eq 2
found_base=0
found_derived=0
for source in "$@"; do
  if grep -Fxq 'interface Base {};' "$source"; then
    found_base=1
  elif grep -Fxq 'interface Derived : Base {};' "$source"; then
    found_derived=1
  else
    exit 1
  fi
done
test "$found_base" -eq 1
test "$found_derived" -eq 1
printf '%s\n' '{"inputs":["Base","Derived"]}' > "$output"
