local M = {}

--- Finds the minimum number of elements of `arr` that need to be changed to
--- make the array palindromic. A palindromic array reads the same backwards
--- and forwards. In one change, you can change one element to any other element.
---
--- Examples:
---   M.smallest_change({1, 2, 3, 5, 4, 7, 9, 6}) == 4
---   M.smallest_change({1, 2, 3, 4, 3, 2, 2}) == 1
---   M.smallest_change({1, 2, 3, 2, 1}) == 0
---
---@param arr integer[]
---@return integer
function M.smallest_change(arr)
  local n = #arr
  local changes = 0
  for i = 1, n // 2 do
    if arr[i] ~= arr[n - i + 1] then
      changes = changes + 1
    end
  end
  return changes
end

return M
