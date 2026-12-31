#!/usr/bin/env bash

# Usage: longest [STRING...]
#
# Out of the list of strings given as arguments, print the longest one to
# stdout, followed by a newline. Print the first one in case of multiple
# strings of the same length. If there are no arguments, print nothing and
# return 1; otherwise return 0.
#
# The length of a string is its number of characters (Unicode code points),
# not its number of bytes. The strings are UTF-8 and the locale is C.UTF-8.
#
# Examples:
#   $ longest                 # prints nothing, returns 1
#   $ longest a b c
#   a
#   $ longest a bb ccc
#   ccc
longest() {
  echo "not implemented" >&2; return 1
}
