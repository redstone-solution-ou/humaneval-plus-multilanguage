#!/usr/bin/env bash

# Perform a binary XOR on two strings that consist only of 1s and 0s,
# and print the result, also as a string of 1s and 0s.
#
# Usage: string_xor A B
# Arguments:
#   A - a string of 0s and 1s
#   B - a string of 0s and 1s
# Outputs:
#   Writes the XOR of A and B to stdout.
#
# Example:
#   $ string_xor 010 110
#   100
string_xor() {
  local a=$1 b=$2 result='' i
  local n=${#a}
  if (( ${#b} < n )); then
    n=${#b}
  fi
  for (( i = 0; i < n; i++ )); do
    if [[ "${a:i:1}" == "${b:i:1}" ]]; then
      result+=0
    else
      result+=1
    fi
  done
  printf '%s\n' "$result"
}
