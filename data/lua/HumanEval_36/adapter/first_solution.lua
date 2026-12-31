local M = {}

--- Counts how many times the digit 7 appears in the decimal form of `value`.
local function count_sevens(value)
  local count = 0
  while value > 0 do
    if value % 10 == 7 then
      count = count + 1
    end
    value = value // 10
  end
  return count
end

--- Returns the number of times the digit 7 appears in the non-negative
--- integers less than `n` that are divisible by 11 or 13.
---
--- Examples:
---
---     fizz_buzz(50) --> 0
---     fizz_buzz(78) --> 2
---     fizz_buzz(79) --> 3
---
---@param n integer
---@return integer
function M.fizz_buzz(n)
  local total = 0
  for i = 0, n - 1 do
    if i % 11 == 0 or i % 13 == 0 then
      total = total + count_sevens(i)
    end
  end
  return total
end

return M
