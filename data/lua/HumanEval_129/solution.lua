local M = {}

--- Finds the minimum path of length k in a grid.
--
-- The grid has N rows and N columns (N >= 2), and k is a positive integer.
-- Every integer in the range [1, N * N] inclusive appears exactly once in the
-- cells of the grid.
--
-- A path can start from any cell, and each step moves to a neighbor cell, that
-- is, a cell that shares an edge with the current cell. A path cannot go off
-- the grid. A path of length k visits exactly k cells, which are not
-- necessarily distinct.
--
-- A path A is less than a path B (both of length k) if the sequence of the
-- values on the cells of A is lexicographically less than the sequence for B:
-- there is an index i (1 <= i <= k) such that lst_A[i] < lst_B[i], and
-- lst_A[j] == lst_B[j] for every j with 1 <= j < i.
--
-- The answer is guaranteed to be unique.
--
-- Examples:
--
--   M.min_path({{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}, 3)  --> {1, 2, 1}
--   M.min_path({{5, 9, 3}, {4, 1, 6}, {7, 8, 2}}, 1)  --> {1}
--
-- @param grid integer[][] the N x N grid, as a sequence of rows
-- @param k integer the length of the path
-- @return integer[] the values on the cells of the minimum path, in order
function M.min_path(grid, k)
  local n = #grid

  -- The best path starts at 1 and alternates with the smallest neighbor of 1.
  local smallest = math.maxinteger
  for r = 1, n do
    for c = 1, n do
      if grid[r][c] == 1 then
        if r > 1 then smallest = math.min(smallest, grid[r - 1][c]) end
        if r < n then smallest = math.min(smallest, grid[r + 1][c]) end
        if c > 1 then smallest = math.min(smallest, grid[r][c - 1]) end
        if c < n then smallest = math.min(smallest, grid[r][c + 1]) end
      end
    end
  end

  local path = {}
  for i = 1, k do
    path[i] = i % 2 == 1 and 1 or smallest
  end
  return path
end

return M
