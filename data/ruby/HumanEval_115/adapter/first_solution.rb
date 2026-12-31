# You are given a rectangular grid of wells. Each row represents a single well,
# and each 1 in a row represents a single unit of water.
# Each well has a corresponding bucket that can be used to extract water from it,
# and all buckets have the same capacity.
# Your task is to use the buckets to empty the wells.
# Return the number of times you need to lower the buckets.
#
# Constraints:
# * all wells have the same length
# * 1 <= grid.length <= 10**2
# * 1 <= grid[i].length <= 10**2
# * grid[i][j] is 0 or 1
# * 1 <= capacity <= 10
#
# @param grid [Array<Array<Integer>>] the wells, one per row
# @param capacity [Integer] the capacity of each bucket
# @return [Integer] the number of times the buckets are lowered
#
# @example
#   max_fill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], 1) # => 6
#
# @example
#   max_fill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], 2) # => 5
#
# @example
#   max_fill([[0, 0, 0], [0, 0, 0]], 5) # => 0
def max_fill(grid, capacity)
  grid.sum { |well| (well.sum + capacity - 1) / capacity }
end
