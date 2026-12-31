local M = {}

--- Returns the sum of the signed digits of `n`.
--- The digits are read from the decimal text, so math.mininteger is safe.
---@param n integer
---@return integer
local function signed_digit_sum(n)
  local sum = 0
  local sign = n < 0 and -1 or 1
  for digit in string.format("%d", n):gmatch("%d") do
    sum = sum + sign * math.tointeger(tonumber(digit))
    sign = 1 -- only the first digit carries the sign
  end
  return sum
end

--- Returns the number of elements of `arr` whose sum of digits is greater than 0.
---
--- If a number is negative, then its first signed digit is negative:
--- e.g. -123 has the signed digits -1, 2 and 3.
---
--- Examples:
---
---     count_nums({}) --> 0
---     count_nums({-1, 11, -11}) --> 1
---     count_nums({1, 1, 2}) --> 3
---
---@param arr integer[]
---@return integer
function M.count_nums(arr)
  local count = 0
  for _, n in ipairs(arr) do
    if signed_digit_sum(n) > 0 then
      count = count + 1
    end
  end
  return count
end

return M
