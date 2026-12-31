# Usage: choose_num X Y
#
# Takes two positive integers X and Y and prints the biggest even integer
# in the range [X, Y] inclusive. If there is no such number, prints -1.
#
# Examples:
#   choose_num 12 15    # prints 14
#   choose_num 13 12    # prints -1
choose_num() {
  local x=$1 y=$2
  local n=$(( y - y % 2 ))
  if (( n >= x )); then
    printf '%d\n' "$n"
  else
    printf '%d\n' -1
  fi
}
