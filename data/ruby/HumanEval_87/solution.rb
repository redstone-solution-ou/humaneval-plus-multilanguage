# Finds every occurrence of an integer in a two-dimensional array.
#
# The data is given as nested arrays. It is similar to a matrix, but unlike in
# a matrix, each row may contain a different number of columns.
#
# Given +rows+ and an integer +x+, find all the integers equal to +x+ and
# return an array of coordinates, [[row1, column1], [row2, column2], ...],
# where each coordinate is a [row, column] pair, with indices starting at 0.
#
# The coordinates are sorted by row in ascending order. Coordinates in the
# same row are sorted by column in descending order.
#
# @param rows [Array<Array<Integer>>] the rows, possibly of different lengths
# @param x [Integer] the integer to find
# @return [Array<Array(Integer, Integer)>] the sorted [row, column] pairs
#
# @example
#   get_row([
#     [1, 2, 3, 4, 5, 6],
#     [1, 2, 3, 4, 1, 6],
#     [1, 2, 3, 4, 5, 1]
#   ], 1) # => [[0, 0], [1, 4], [1, 0], [2, 5], [2, 0]]
#   get_row([], 1) # => []
#   get_row([[], [1], [1, 2, 3]], 3) # => [[2, 2]]
def get_row(rows, x)
  rows.each_with_index.flat_map do |row, i|
    (row.length - 1).downto(0).select { |j| row[j] == x }.map { |j| [i, j] }
  end
end
