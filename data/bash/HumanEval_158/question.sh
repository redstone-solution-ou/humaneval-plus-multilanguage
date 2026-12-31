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
  echo "not implemented" >&2; return 1
}
