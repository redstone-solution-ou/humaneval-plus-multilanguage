#!/usr/bin/env bash

# flip_case STRING
#
# For a given string, flip lowercase characters to uppercase and uppercase
# to lowercase.
#
# Arguments: $1 - the string (UTF-8, it can be empty)
# Output:    the flipped string on stdout, followed by a newline
#
# The locale is C.UTF-8. A character is a Unicode code point, not a byte, and
# non-ASCII letters are flipped too. The full Unicode case mappings apply:
#   - one character can become several ('ß' gives 'SS');
#   - 'Σ' gives 'ς' at the end of a word, and 'σ' elsewhere;
#   - titlecase characters (such as 'ǅ') and characters without case do not
#     change.
#
# Example:
#   $ flip_case 'Hello'
#   hELLO
flip_case() {
  echo "not implemented" >&2; return 1
}
