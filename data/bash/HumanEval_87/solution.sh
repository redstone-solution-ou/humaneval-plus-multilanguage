# Usage: get_row [ROW...] X
#
# You are given 2-dimensional data as a list of rows, which is similar to a
# matrix; however, unlike in a matrix, each row may contain a different number
# of columns.
#
# Each ROW is one word that holds the integers of the row, separated by single
# spaces (an empty word is an empty row). The last argument, X, is an integer.
# There may be no ROW at all.
#
# Find the integers equal to X in the rows, and write the coordinates of each
# one to stdout, one per line, as "row column", both starting with 0.
# Sort the coordinates by row in ascending order, and the coordinates of the
# same row by column in descending order.
# If X is not found, write nothing. The exit status is 0 in all cases.
#
# Examples:
#   get_row "1 2 3 4 5 6" "1 2 3 4 1 6" "1 2 3 4 5 1" 1
#     0 0
#     1 4
#     1 0
#     2 5
#     2 0
#   get_row 1
#     (no output)
#   get_row "" "1" "1 2 3" 3
#     2 2
get_row() {
  local x=${!#}
  local line r=0 c
  local -a row
  for line in "${@:1:$#-1}"; do
    read -ra row <<< "$line"
    for ((c = ${#row[@]} - 1; c >= 0; c--)); do
      if ((row[c] == x)); then
        printf '%d %d\n' "$r" "$c"
      fi
    done
    ((r += 1))
  done
  return 0
}
