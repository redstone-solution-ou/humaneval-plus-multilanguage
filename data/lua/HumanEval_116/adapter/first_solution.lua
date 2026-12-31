local M = {}

-- Counts the ones in the binary representation of the absolute value of n.
local function count_ones(n)
  n = math.abs(n)
  local count = 0
  while n ~= 0 do
    n = n & (n - 1)
    count = count + 1
  end
  return count
end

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
  local result = table.move(arr, 1, #arr, 1, {})
  table.sort(result, function(a, b)
    local ones_a, ones_b = count_ones(a), count_ones(b)
    if ones_a ~= ones_b then
      return ones_a < ones_b
    end
    return a < b
  end)
  return result
end

return M
