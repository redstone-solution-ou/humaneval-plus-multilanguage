local M = {}

--- Returns the sum of the elements with at most two digits among the first
--- `k` elements of `arr`. The minus sign of a negative number is not a digit.
---
--- Constraints:
---   1. 1 <= #arr <= 100
---   2. 1 <= k <= #arr
---
--- Example:
---
---     M.add_elements({111, 21, 3, 4000, 5, 6, 7, 8, 9}, 4) --> 24 (sum of 21 + 3)
---
---@param arr integer[] a non-empty array of integers
---@param k integer the number of leading elements to consider
---@return integer
function M.add_elements(arr, k)
  local sum = 0
  for i = 1, k do
    local x = arr[i]
    if x >= -99 and x <= 99 then
      sum = sum + x
    end
  end
  return sum
end

return M
