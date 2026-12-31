#!/usr/bin/env bash

# Usage: prime_length STRING
#
# Succeeds if the length of STRING, in characters, is a prime number.
#
# Arguments:
#   $1 - the string (it may be empty)
# Output:
#   none
# Returns:
#   0 if the length is a prime number, 1 otherwise
#
# Examples:
#   prime_length 'Hello'    # returns 0 (true)
#   prime_length 'abcdcba'  # returns 0 (true)
#   prime_length 'kittens'  # returns 0 (true)
#   prime_length 'orange'   # returns 1 (false)
prime_length() {
  local n=${#1} i
  (( n >= 2 )) || return 1
  for (( i = 2; i * i <= n; i++ )); do
    (( n % i != 0 )) || return 1
  done
  return 0
}
