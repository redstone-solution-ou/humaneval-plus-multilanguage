#!/usr/bin/env bash

# histogram TEXT
#
# TEXT is a string of lowercase letters separated by spaces. Find the letters
# with the most repetitions and print each of them with its count.
# If several letters have the same highest count, print all of them.
#
# Arguments:
#   $1 - the space separated letters, as one word (it can be empty)
# Output:
#   one line "LETTER COUNT" on stdout for each most repeated letter, in any
#   order; nothing if TEXT has no letters
# Returns:
#   0
#
# The text is UTF-8 and can hold non-ASCII letters: a letter is one Unicode
# code point, not one byte.
#
# Examples (the lines can be in any order):
#   histogram 'a b c'      # prints the lines "a 1", "b 1" and "c 1"
#   histogram 'a b b a'    # prints the lines "a 2" and "b 2"
#   histogram 'a b c a b'  # prints the lines "a 2" and "b 2"
#   histogram 'b b b b a'  # prints the line "b 4"
#   histogram ''           # prints nothing
histogram() {
  echo "not implemented" >&2; return 1
}
