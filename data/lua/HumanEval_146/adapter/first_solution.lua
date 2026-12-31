local M = {}

--- Returns the first (most significant) decimal digit of a positive integer.
---@param n integer
---@return integer
local function first_digit(n)
  while n >= 10 do
    n = n // 10
  end
  return n
end

--- Returns the number of elements of an array that are greater than 10 and
--- whose first and last digits are both odd (1, 3, 5, 7, 9).
---
--- Examples:
---   M.special_filter({15, -73, 14, -15}) --> 1
---   M.special_filter({33, -2, -3, 45, 21, 109}) --> 2
---
---@param nums integer[] the array of integers
---@return integer count the number of matching elements
function M.special_filter(nums)
  local count = 0
  for _, n in ipairs(nums) do
    -- The last digit is odd exactly when the number is odd.
    if n > 10 and n % 2 == 1 and first_digit(n) % 2 == 1 then
      count = count + 1
    end
  end
  return count
end

return M
