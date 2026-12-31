#!/usr/bin/env bash

# Usage: find_max WORD...
#
# Takes a list of different words, one per argument, and writes to stdout the
# word with the maximum number of unique characters. If several words have the
# maximum number of unique characters, writes the one that comes first in
# lexicographical order.
#
# Examples:
#   find_max name of string      # prints: string
#   find_max name enam game      # prints: enam
#   find_max aaaaaaa bb cc       # prints: aaaaaaa
find_max() {
  local word ch uniq best=""
  local -i i count max=-1

  for word in "$@"; do
    uniq=""
    for ((i = 0; i < ${#word}; i++)); do
      ch=${word:i:1}
      if [[ $uniq != *"$ch"* ]]; then
        uniq+=$ch
      fi
    done
    count=${#uniq}
    if ((count > max)) || { ((count == max)) && [[ $word < $best ]]; }; then
      max=count
      best=$word
    fi
  done

  printf '%s\n' "$best"
}
