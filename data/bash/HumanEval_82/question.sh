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
  echo "not implemented" >&2; return 1
}
