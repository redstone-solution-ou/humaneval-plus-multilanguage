local M = {}

--- Counts the hexadecimal digits of a number that are primes.
---
--- A prime number is a natural number greater than 1 that is not a product
--- of two smaller natural numbers: 2, 3, 5, 7, 11, 13, 17, ...
--- The hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F,
--- so the digits to count are 2, 3, 5, 7, B (decimal 11) and D (decimal 13).
---
--- You may assume that the input is always correct or an empty string, and
--- that the symbols A, B, C, D, E, F are always uppercase.
---
--- Examples:
---   M.hex_key("AB")               --> 1
---   M.hex_key("1077E")            --> 2
---   M.hex_key("ABED1A33")         --> 4
---   M.hex_key("123456789ABCDEF0") --> 6
---   M.hex_key("2020")             --> 2
---
---@param num string the hexadecimal number
---@return integer count the number of prime digits
function M.hex_key(num)
  local _, count = num:gsub("[2357BD]", "")
  return count
end

return M
