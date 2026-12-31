local M = {}

--- Returns the k largest numbers of an array, sorted in ascending order.
---
--- Given an array `arr` of integers and a non-negative integer `k`, returns a
--- new sorted array of length `k` with the `k` maximum numbers in `arr`.
---
--- Example 1:
---
---     maximum({-3, -4, 5}, 3) --> {-4, -3, 5}
---
--- Example 2:
---
---     maximum({4, -4, 4}, 2) --> {4, 4}
---
--- Example 3:
---
---     maximum({-3, 2, 1, 2, -1, -2, 1}, 1) --> {2}
---
--- Notes:
---   1. The length of the array is in the range [1, 1000].
---   2. The elements of the array are in the range [-1000, 1000].
---   3. 0 <= k <= #arr
---
---@param arr integer[]
---@param k integer
---@return integer[]
function M.maximum(arr, k)
  local sorted = table.move(arr, 1, #arr, 1, {})
  table.sort(sorted)
  return table.move(sorted, #sorted - k + 1, #sorted, 1, {})
end

return M
