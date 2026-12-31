local M = {}

--- Convert a non-negative integer to its binary representation.
local function to_binary(value)
  if value == 0 then
    return "0"
  end
  local bits = ""
  while value > 0 do
    bits = (value & 1) .. bits
    value = value >> 1
  end
  return bits
end

--- Given a non-negative integer n, return the sum of its decimal digits,
--- written in binary.
---
--- Examples:
---   For n = 1000, the sum of the digits is 1, so the output is "1".
---   For n = 150, the sum of the digits is 6, so the output is "110".
---   For n = 147, the sum of the digits is 12, so the output is "1100".
---
---   solve(1000) --> "1"
---   solve(150)  --> "110"
---   solve(147)  --> "1100"
---
--- @param n integer the number, with 0 <= n <= 10000
--- @return string the digit sum as a string of binary digits, without a prefix or leading zeros ("0" for a sum of 0)
function M.solve(n)
  local sum = 0
  while n > 0 do
    sum = sum + n % 10
    n = n // 10
  end
  return to_binary(sum)
end

return M
