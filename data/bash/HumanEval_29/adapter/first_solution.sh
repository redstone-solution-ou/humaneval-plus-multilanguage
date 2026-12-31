#!/usr/bin/env bash

# Filter a list of strings, keeping only the ones that start with a given prefix.
#
# Usage: filter_by_prefix PREFIX [STRING...]
#
# Arguments:
#   PREFIX     the prefix to look for, taken literally (not as a glob or a
#              regex); it can be empty
#   STRING...  the strings to filter, one per word; there can be none
#
# Output:
#   The strings that start with PREFIX, in their original order, each followed
#   by a newline. Nothing is printed when no string matches.
#
# Strings are UTF-8 text and can hold non-ASCII characters. A character is a
# Unicode code point, not a byte.
#
# Examples:
#   $ filter_by_prefix 'a'
#   (prints nothing)
#   $ filter_by_prefix 'a' 'abc' 'bcd' 'cde' 'array'
#   abc
#   array
filter_by_prefix() {
  local prefix=$1 s
  shift
  for s in "$@"; do
    if [[ $s == "$prefix"* ]]; then
      printf '%s\n' "$s"
    fi
  done
  return 0
}
