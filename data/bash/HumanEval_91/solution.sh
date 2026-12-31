#!/usr/bin/env bash

# Usage: is_bored TEXT
#
# You'll be given a string of words, and your task is to count the number
# of boredoms. A boredom is a sentence that starts with the word "I".
# Sentences are delimited by '.', '?' or '!'.
#
# Arguments:
#   $1 - the string of words
# Outputs:
#   Writes the number of boredoms to stdout.
#
# For example:
#   $ is_bored "Hello world"
#   0
#   $ is_bored "The sky is blue. The sun is shining. I love this weather"
#   1
is_bored() {
  local rest=$1
  local -i count=0

  # A sentence starts after its leading whitespace.
  rest=${rest#"${rest%%[![:space:]]*}"}
  while true; do
    if [[ $rest == "I "* ]]; then
      count+=1
    fi
    [[ $rest == *[.?!]* ]] || break
    # Drop the current sentence, its delimiter and the whitespace after it.
    rest=${rest#*[.?!]}
    rest=${rest#"${rest%%[![:space:]]*}"}
  done

  printf '%d\n' "$count"
}
