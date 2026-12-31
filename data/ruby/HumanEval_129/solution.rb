# Given a grid with N rows and N columns (N >= 2) and a positive integer k,
# each cell of the grid contains a value. Every integer in the range
# 1..(N * N) appears exactly once on the cells of the grid.
#
# Find the minimum path of length k in the grid. You can start from any cell,
# and in each step you can move to any of the neighbor cells, in other words,
# to a cell that shares an edge with your current cell.
#
# Note that a path of length k means visiting exactly k cells (not necessarily
# distinct). You CANNOT go off the grid.
#
# A path A (of length k) is considered less than a path B (of length k) if,
# after making the ordered arrays of the values on the cells that A and B go
# through (call them lst_a and lst_b), lst_a is lexicographically less than
# lst_b. In other words, there is an index i (0 <= i < k) such that
# lst_a[i] < lst_b[i], and for any j (0 <= j < i), lst_a[j] == lst_b[j].
#
# It is guaranteed that the answer is unique.
#
# Return an ordered array of the values on the cells that the minimum path
# goes through.
#
# @param grid [Array<Array<Integer>>]
# @param k [Integer]
# @return [Array<Integer>]
#
# @example
#   min_path([[1, 2, 3], [4, 5, 6], [7, 8, 9]], 3) # => [1, 2, 1]
#   min_path([[5, 9, 3], [4, 1, 6], [7, 8, 2]], 1) # => [1]
def min_path(grid, k)
  n = grid.length
  row = grid.index { |values| values.include?(1) }
  col = grid[row].index(1)

  neighbors = [[row - 1, col], [row + 1, col], [row, col - 1], [row, col + 1]]
  smallest = neighbors
             .select { |r, c| r.between?(0, n - 1) && c.between?(0, n - 1) }
             .map { |r, c| grid[r][c] }
             .min

  # The best path starts at 1 and alternates with its smallest neighbor.
  Array.new(k) { |i| i.even? ? 1 : smallest }
end
