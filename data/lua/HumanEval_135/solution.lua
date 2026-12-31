local M = {}

--- Returns the largest index of an element which is not greater than or equal
--- to the element immediately preceding it. If no such element exists, returns -1.
--- The given array will not contain duplicate values.
---
--- The returned index is zero-based: the first element of `arr` (`arr[1]` in Lua)
--- has index 0, the second one has index 1, and so on.
---
--- Examples:
---   M.can_arrange({1, 2, 4, 3, 5}) --> 3
---   M.can_arrange({1, 2, 3}) --> -1
---
---@param arr number[]
---@return integer
function M.can_arrange(arr)
  for i = #arr, 2, -1 do
    if arr[i] < arr[i - 1] then
      return i - 1 -- convert to a zero-based index
    end
  end
  return -1
end

return M
