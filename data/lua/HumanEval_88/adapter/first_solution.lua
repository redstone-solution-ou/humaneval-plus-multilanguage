local M = {}

--- Returns a sorted copy of an array of non-negative integers.
---
--- The copy is sorted in ascending order if the sum of the first and last
--- elements of the given array is odd, and in descending order if that sum
--- is even.
---
--- Note: the given array must not be modified.
---
--- Examples:
---   sort_array({})                    --> {}
---   sort_array({5})                   --> {5}
---   sort_array({2, 4, 3, 0, 1, 5})    --> {0, 1, 2, 3, 4, 5}
---   sort_array({2, 4, 3, 0, 1, 5, 6}) --> {6, 5, 4, 3, 2, 1, 0}
---
---@param array integer[]
---@return integer[]
function M.sort_array(array)
  local sorted = table.move(array, 1, #array, 1, {})
  if #sorted == 0 then
    return sorted
  end

  -- Integer addition may wrap around, but the parity of the sum is preserved.
  if (array[1] + array[#array]) % 2 == 1 then
    table.sort(sorted)
  else
    table.sort(sorted, function(a, b) return a > b end)
  end
  return sorted
end

return M
