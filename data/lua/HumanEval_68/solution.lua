local M = {}

--- Given an array representing a branch of a tree that has non-negative integer
--- nodes, your task is to pluck one of the nodes and return it.
--- The plucked node should be the node with the smallest even value.
--- If multiple nodes with the same smallest even value are found, return the
--- node that has the smallest index.
---
--- The plucked node should be returned in a table, { smallest_value, its_index }.
--- The returned index is counted from 0: the first node, arr[1], has index 0.
--- If there are no even values or the given array is empty, return {}.
---
--- Example 1:
---   pluck({4, 2, 3}) --> {2, 1}
---   Explanation: 2 has the smallest even value, and 2 has the smallest index.
---
--- Example 2:
---   pluck({1, 2, 3}) --> {2, 1}
---   Explanation: 2 has the smallest even value, and 2 has the smallest index.
---
--- Example 3:
---   pluck({}) --> {}
---
--- Example 4:
---   pluck({5, 0, 3, 0, 4, 2}) --> {0, 1}
---   Explanation: 0 is the smallest value, but there are two zeros,
---   so we will choose the first zero, which has the smallest index.
---
--- Constraints:
---   * 0 <= #arr <= 10000
---   * 0 <= node value
---
---@param arr integer[]
---@return integer[]
function M.pluck(arr)
  local best, best_index
  for i, value in ipairs(arr) do
    if value % 2 == 0 and (best == nil or value < best) then
      best, best_index = value, i - 1
    end
  end
  if best == nil then
    return {}
  end
  return { best, best_index }
end

return M
