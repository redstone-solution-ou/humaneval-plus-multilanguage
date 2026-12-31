# Given two positive integers a and b, print the even digits between a
# and b (inclusive), in ascending order. a may be greater than b.
#
# Usage: generate_integers A B
#
# Writes the digits to stdout, one per line. Writes nothing if there are none.
#
# Examples:
#   generate_integers 2 8     # prints 2, 4, 6 and 8, one per line
#   generate_integers 8 2     # prints 2, 4, 6 and 8, one per line
#   generate_integers 10 14   # prints nothing
generate_integers() {
  local lo=$1 hi=$2 d
  if (( lo > hi )); then
    lo=$2 hi=$1
  fi
  for d in 2 4 6 8; do
    if (( d >= lo && d <= hi )); then
      printf '%d\n' "$d"
    fi
  done
}
