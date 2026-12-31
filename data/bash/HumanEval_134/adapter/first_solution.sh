#!/usr/bin/env bash

# Usage: check_if_last_char_is_a_letter TXT
#
# Succeeds if the last character of the string TXT is an alphabetical
# character (a-z or A-Z) and is not a part of a word, and fails otherwise.
# Note: a "word" is a group of characters separated by space.
#
# Prints nothing. The result is the exit status: 0 for true, 1 for false.
#
# Examples:
#   check_if_last_char_is_a_letter "apple pie"      # exit status 1 (false)
#   check_if_last_char_is_a_letter "apple pi e"     # exit status 0 (true)
#   check_if_last_char_is_a_letter "apple pi e "    # exit status 1 (false)
#   check_if_last_char_is_a_letter ""               # exit status 1 (false)
check_if_last_char_is_a_letter() {
  # Keep only what follows the last space (the whole string if there is none).
  local last=${1##* }
  [[ $last == [a-zA-Z] ]]
}
