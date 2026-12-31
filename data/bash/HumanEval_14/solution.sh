#!/usr/bin/env bash

# Print all the prefixes of a string, from the shortest to the longest.
#
# Usage: all_prefixes STRING
#
# Arguments:
#   STRING  the input string (UTF-8 text, in the C.UTF-8 locale). A character
#           is a Unicode code point, not a byte.
# Output:
#   Writes the prefixes to stdout, each one followed by a newline. The last
#   prefix is STRING itself. Prints nothing if STRING is empty.
#
# Example:
#   $ all_prefixes 'abc'
#   a
#   ab
#   abc
all_prefixes() {
  local string=$1
  local -i i n=${#string}
  for ((i = 1; i <= n; i++)); do
    printf '%s\n' "${string:0:i}"
  done
}
