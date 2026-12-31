#!/usr/bin/env bash

# Usage: intersperse DELIMITER [NUMBER...]
#
# Insert the number DELIMITER between every two consecutive items of the
# list NUMBER... and write the resulting list to stdout, one number per line.
# With no NUMBER, write nothing. The exit status is 0.
#
# All numbers are 64-bit integers.
#
# Examples:
#   $ intersperse 4
#   $ intersperse 4 1 2 3
#   1
#   4
#   2
#   4
#   3
intersperse() {
  local delimiter=$1 number
  shift
  if (( $# == 0 )); then
    return 0
  fi
  printf '%s\n' "$1"
  shift
  for number in "$@"; do
    printf '%s\n' "$delimiter" "$number"
  done
}
