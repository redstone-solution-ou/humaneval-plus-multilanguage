#!/usr/bin/env bash

# Usage: total_match N1 [LST1_ITEM...] [LST2_ITEM...]
#
# Takes two lists of strings and prints the list whose strings have fewer
# characters in total than those of the other list. If the two lists have the
# same number of characters, prints the first list.
#
# Arguments:
#   N1            number of items of the first list (0 or more)
#   LST1_ITEM...  the N1 items of the first list
#   LST2_ITEM...  the items of the second list: all the remaining arguments
#
# Output:
#   The items of the chosen list on stdout, in order, each one followed by a
#   NUL byte (as with printf '%s\0'), so that an item can hold any text.
#   An empty list prints nothing at all; an empty string prints a lone NUL.
#
# A character is a Unicode code point, not a byte: "é" and "😀" each count as 1.
# The strings are UTF-8 and the locale is C.UTF-8.
#
# Examples (the output is shown as a list of items):
#   total_match 0                                 # -> ()
#   total_match 2 hi admin hI Hi                  # -> (hI Hi)
#   total_match 2 hi admin hi hi admin project    # -> (hi admin)
#   total_match 2 hi admin hI hi hi               # -> (hI hi hi)
#   total_match 1 4 1 2 3 4 5                     # -> (4)
total_match() {
  local n1=$1
  shift
  local -a lst1=("${@:1:n1}") lst2=("${@:n1+1}")
  local s total1=0 total2=0

  for s in "${lst1[@]}"; do
    total1=$((total1 + ${#s}))
  done
  for s in "${lst2[@]}"; do
    total2=$((total2 + ${#s}))
  done

  if ((total1 <= total2)); then
    _print_items "${lst1[@]}"
  else
    _print_items "${lst2[@]}"
  fi
}

# Prints each argument followed by a NUL byte; prints nothing without arguments.
_print_items() {
  if (($# > 0)); then
    printf '%s\0' "$@"
  fi
}
