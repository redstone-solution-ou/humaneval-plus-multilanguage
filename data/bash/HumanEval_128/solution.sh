#!/usr/bin/env bash

# Usage: prod_signs [INTEGER...]
#
# The arguments are the items of an array of integers. Print the sum of the
# magnitudes of the integers multiplied by the product of the signs of all the
# integers, where each sign is represented by 1, -1 or 0.
#
# With no arguments (an empty array), print nothing and return 0.
#
# Examples:
#   $ prod_signs 1 2 2 -4
#   -9
#   $ prod_signs 0 1
#   0
#   $ prod_signs        # prints nothing, exit status 0
prod_signs() {
  local n sum=0 sign=1

  if (( $# == 0 )); then
    return 0
  fi

  for n in "$@"; do
    if (( n < 0 )); then
      sum=$(( sum - n ))
      sign=$(( -sign ))
    elif (( n == 0 )); then
      sign=0
    else
      sum=$(( sum + n ))
    fi
  done

  printf '%d\n' "$(( sum * sign ))"
}
