local M = {}

--- Converts a non-negative integer to a binary string with the prefix "0b".
local function to_binary(value)
  if value == 0 then
    return "0b0"
  end
  local digits = {}
  while value > 0 do
    digits[#digits + 1] = tostring(value & 1)
    value = value >> 1
  end
  return "0b" .. table.concat(digits):reverse()
end

--- Computes the average of the integers from n through m (including n and m),
--- rounds it to the nearest integer, and converts that to binary.
---
--- An average that is exactly halfway between two integers is rounded to the
--- even one (for example, 26.5 is rounded to 26).
---
--- The result is a string of binary digits with the prefix "0b" and no leading
--- zeros. If n is greater than m, the result is the integer -1.
---
--- Examples:
---   rounded_avg(1, 5)   --> "0b11"
---   rounded_avg(7, 5)   --> -1
---   rounded_avg(10, 20) --> "0b1111"
---   rounded_avg(20, 33) --> "0b11010"
---
---@param n integer a positive integer
---@param m integer a positive integer
---@return string|integer
function M.rounded_avg(n, m)
  if n > m then
    return -1
  end
  -- The average of consecutive integers is the midpoint of the two ends.
  local sum = n + m
  local avg = sum // 2
  if sum % 2 == 1 and avg % 2 == 1 then
    avg = avg + 1 -- a tie: round to the even neighbor
  end
  return to_binary(avg)
end

return M
