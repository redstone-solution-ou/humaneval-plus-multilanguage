local M = {}

--- You are given a rectangular grid of wells. Each row represents a single well,
--- and each 1 in a row represents a single unit of water.
--- Each well has a corresponding bucket that can be used to extract water from it,
--- and all buckets have the same capacity.
--- Your task is to use the buckets to empty the wells.
--- Return the number of times you need to lower the buckets.
---
--- Example 1:
---   M.max_fill({{0, 0, 1, 0}, {0, 1, 0, 0}, {1, 1, 1, 1}}, 1) --> 6
---
--- Example 2:
---   M.max_fill({{0, 0, 1, 1}, {0, 0, 0, 0}, {1, 1, 1, 1}, {0, 1, 1, 1}}, 2) --> 5
---
--- Example 3:
---   M.max_fill({{0, 0, 0}, {0, 0, 0}}, 5) --> 0
---
--- Constraints:
---   * all wells have the same length
---   * 1 <= #grid <= 10^2
---   * 1 <= #grid[i] <= 10^2
---   * grid[i][j] is 0 or 1
---   * 1 <= capacity <= 10
---
---@param grid integer[][] the wells, one row per well
---@param capacity integer the capacity of each bucket
---@return integer # the number of times the buckets are lowered
function M.max_fill(grid, capacity)
  local total = 0
  for _, well in ipairs(grid) do
    local water = 0
    for _, unit in ipairs(well) do
      water = water + unit
    end
    total = total + (water + capacity - 1) // capacity
  end
  return total
end

return M
