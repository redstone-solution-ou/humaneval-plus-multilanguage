#!/usr/bin/env bash

# _less_than A B: succeed if A < B, for integers or decimal numbers.
_less_than() {
  local int_re='^-?(0|[1-9][0-9]*)$'
  if [[ $1 =~ $int_re && $2 =~ $int_re ]]; then
    (( $1 < $2 ))
  else
    gawk -- 'BEGIN { exit !(ARGV[1] + 0 < ARGV[2] + 0) }' "$1" "$2"
  fi
}

# Usage: below_threshold THRESHOLD [NUMBER...]
#
# Succeed if every NUMBER is strictly below THRESHOLD.
# THRESHOLD is an integer; each NUMBER is an integer or a decimal number.
# Prints nothing: the result is the exit status, 0 for true and 1 for false.
#
# Examples:
#   $ below_threshold 100 1 2 4 10 && echo yes || echo no
#   yes
#   $ below_threshold 5 1 20 4 10 && echo yes || echo no
#   no
below_threshold() {
  local threshold=$1 number
  shift
  for number in "$@"; do
    _less_than "$number" "$threshold" || return 1
  done
  return 0
}
