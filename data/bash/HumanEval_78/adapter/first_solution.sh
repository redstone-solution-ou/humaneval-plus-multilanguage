#!/usr/bin/env bash

# hex_key NUM
#
# Counts the hexadecimal digits of NUM that are prime numbers (a prime is a
# natural number greater than 1 that is not a product of two smaller natural
# numbers).
#
# Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
# Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
# So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
#
# Arguments:
#   $1 - NUM, a hexadecimal number as a string. It is always correct or the
#        empty string, and the digits A, B, C, D, E, F are always uppercase.
# Output:
#   Writes the count to stdout, as a decimal integer.
#
# Examples:
#   hex_key "AB"                 # prints 1
#   hex_key "1077E"              # prints 2
#   hex_key "ABED1A33"           # prints 4
#   hex_key "123456789ABCDEF0"   # prints 6
#   hex_key "2020"               # prints 2
hex_key() {
  local num=$1
  local primes=${num//[!2357BD]/}
  printf '%d\n' "${#primes}"
}
