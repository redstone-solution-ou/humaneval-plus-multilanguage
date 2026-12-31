# Usage: filter_integers [VALUE...]
#
# Filter the given values of any type only for integers.
#
# Each argument is one value, written as a JSON text:
#   integer   5  -12
#   float     3.14  5.0  1e+16
#   string    "abc"  "5"     (the double quotes are part of the word)
#   other     true  false  null  [1, 2]  {"a": 1}
#
# Writes the integers to stdout, one per line, in their original order.
# Writes nothing if there are none. A float such as 5.0, a string such as "5",
# a boolean, and an integer inside an array or an object do not count.
#
# Examples:
#   $ filter_integers '"a"' 3.14 5
#   5
#   $ filter_integers 1 2 3 '"abc"' '{}' '[]'
#   1
#   2
#   3
filter_integers() {
  local value
  for value in "$@"; do
    if [[ $value =~ ^-?[0-9]+$ ]]; then
      printf '%s\n' "$value"
    fi
  done
  return 0
}
