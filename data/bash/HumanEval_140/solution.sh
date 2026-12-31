#!/usr/bin/env bash

# Usage: fix_spaces TEXT
#
# Given a string TEXT, replace all spaces in it with underscores, and if the
# string has more than 2 consecutive spaces, replace each such run of
# consecutive spaces with a single "-".
#
# Only the space character (U+0020) counts as a space: tabs, newlines and other
# whitespace are left unchanged. TEXT is UTF-8 and may hold non-ASCII text; a
# character is a Unicode code point, not a byte.
#
# Arguments:
#   $1 - TEXT, the string to convert (may be empty)
# Output:
#   The resulting string on stdout, followed by one newline.
#
# Examples:
#   fix_spaces "Example"        # prints: Example
#   fix_spaces "Example 1"      # prints: Example_1
#   fix_spaces " Example 2"     # prints: _Example_2
#   fix_spaces " Example   3"   # prints: _Example-3
fix_spaces() {
  local text=$1
  local long_run=' {3,}'

  # The regex matches the leftmost run in full, so each pass replaces one run.
  while [[ $text =~ $long_run ]]; do
    text=${text/"${BASH_REMATCH[0]}"/-}
  done

  printf '%s\n' "${text// /_}"
}
