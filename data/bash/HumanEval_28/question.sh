#!/usr/bin/env bash

# Concatenate a list of strings into a single string.
#
# Usage: concatenate [STRING...]
#
# Arguments: the strings of the list, one per word (there may be none).
# Output:    the concatenated string on stdout, followed by one newline.
#
# The strings are UTF-8 text and can hold non-ASCII characters. A character is
# a Unicode code point, not a byte. Every character is kept as it is, also
# whitespace and backslashes.
#
# Examples:
#   $ concatenate
#
#   $ concatenate a b c
#   abc
concatenate() {
  echo "not implemented" >&2; return 1
}
