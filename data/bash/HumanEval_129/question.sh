# Usage: min_path ROW... K
#
# Given a grid with N rows and N columns (N >= 2) and a positive integer K,
# each cell of the grid contains a value. Every integer in the range
# [1, N * N] inclusive appears exactly once on the cells of the grid.
#
# Each ROW is one word that holds the N values of a row, separated by single
# spaces. The N rows come first, from top to bottom, and K is the last argument.
#
# Find the minimum path of length K in the grid. You can start from any cell,
# and in each step you can move to any of the neighbor cells, in other words,
# you can go to cells which share an edge with your current cell.
# Please note that a path of length K means visiting exactly K cells (not
# necessarily distinct).
# You CANNOT go off the grid.
# A path A (of length K) is considered less than a path B (of length K) if,
# after making the ordered lists of the values on the cells that A and B go
# through (let's call them lst_A and lst_B), lst_A is lexicographically less
# than lst_B (values compare as integers). In other words, there exists an
# index i (1 <= i <= K) such that lst_A[i] < lst_B[i] and for any j
# (1 <= j < i) we have lst_A[j] = lst_B[j].
# It is guaranteed that the answer is unique.
#
# Writes to stdout, on one line and separated by single spaces, the ordered
# values on the cells that the minimum path goes through.
#
# Examples:
#   min_path "1 2 3" "4 5 6" "7 8 9" 3    # prints: 1 2 1
#   min_path "5 9 3" "4 1 6" "7 8 2" 1    # prints: 1
min_path() {
  echo "not implemented" >&2; return 1
}
