#!/usr/bin/env bash

# I think we all remember that feeling when the result of some long-awaited
# event is finally known. The feelings and thoughts you have at that moment are
# definitely worth noting down and comparing.
# Your task is to determine if a person correctly guessed the results of a
# number of matches.
# You are given the scores and the guesses, two lists of integers of equal
# length, where each index shows a match. All the scores come first, then all
# the guesses, one integer per argument: the first half of the arguments is the
# scores, and the second half is the guesses.
# Print a list of the same length denoting how far off each guess was. If they
# have guessed correctly, the value is 0, and if not, the value is the absolute
# difference between the guess and the score.
#
# Usage: compare [SCORE...] [GUESS...]
# Output: the values on one line of stdout, separated by single spaces
#         (an empty line if there are no matches).
#
# Examples:
#   $ compare 1 2 3 4 5 1  1 2 3 4 2 -2
#   0 0 0 0 3 3
#   $ compare 0 5 0 0 0 4  4 1 1 0 0 -2
#   4 4 1 0 0 6
compare() {
  local IFS=' '
  local n=$(($# / 2))
  local -a game=("${@:1:n}") guess=("${@:n+1}") result=()
  local i diff
  for ((i = 0; i < n; i++)); do
    diff=$((game[i] - guess[i]))
    result+=("${diff#-}")
  done
  printf '%s\n' "${result[*]}"
}
