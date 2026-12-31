#!/usr/bin/env bash

# In this problem, you will implement a function that takes two lists of
# integers, and determines whether it is possible to perform an exchange of
# elements between them to make lst1 a list of only even numbers.
# There is no limit on the number of exchanged elements between lst1 and lst2.
# If it is possible to exchange elements between lst1 and lst2 to make all the
# elements of lst1 even, print "YES". Otherwise, print "NO".
#
# Usage: exchange LST1_ITEM... -- LST2_ITEM...
#   Each item is one argument, and a single "--" separates lst1 from lst2.
#   Items can be negative.
# Output: YES or NO, on stdout.
#
# For example:
#   exchange 1 2 3 4 -- 1 2 3 4    # prints YES
#   exchange 1 2 3 4 -- 1 5 3 4    # prints NO
#
# It is assumed that the input lists will be non-empty.
exchange() {
  echo "not implemented" >&2; return 1
}
