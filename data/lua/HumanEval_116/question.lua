local M = {}

--- Sorts an array of integers in ascending order of the number of ones in
--- their binary representation. Integers with the same number of ones are
--- sorted by their decimal value, in ascending order.
---
--- For a negative integer, count the ones in the binary representation of its
--- absolute value (for example, -6 has two ones, as 6 is 110 in binary).
---
--- Returns a new array and leaves `arr` unchanged.
---
--- Examples:
---   sort_array({1, 5, 2, 3, 4})      --> {1, 2, 4, 3, 5}
---   sort_array({-2, -3, -4, -5, -6}) --> {-4, -2, -6, -5, -3}
---   sort_array({1, 0, 2, 3, 4})      --> {0, 1, 2, 4, 3}
---
---@param arr integer[]
---@return integer[]
function M.sort_array(arr)
  error("not implemented")
end

return M
