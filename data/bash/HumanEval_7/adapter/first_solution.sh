#!/usr/bin/env bash

# Filter a list of strings, keeping only the ones that contain a given substring.
#
# Usage: filter_by_substring SUBSTRING [STRING...]
#
# Writes each STRING that contains SUBSTRING to stdout, in the original order,
# each followed by a newline. Writes nothing if no STRING matches.
# SUBSTRING is literal text, not a pattern.
#
# Examples:
#   $ filter_by_substring 'a'
#   (no output)
#   $ filter_by_substring 'a' 'abc' 'bacd' 'cde' 'array'
#   abc
#   bacd
#   array
filter_by_substring() {
  local substring=$1 string
  shift
  for string in "$@"; do
    if [[ $string == *"$substring"* ]]; then
      printf '%s\n' "$string"
    fi
  done
  return 0
}
