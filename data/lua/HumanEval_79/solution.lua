local M = {}

--- Converts a non-negative integer to binary format.
--
-- Returns a string in which each character represents a binary digit,
-- '0' or '1'. The string also has the extra characters "db" at the
-- beginning and at the end, which are there to help with the format.
--
-- Examples:
--   decimal_to_binary(15)  --> "db1111db"
--   decimal_to_binary(32)  --> "db100000db"
--
-- @param decimal integer: the non-negative number to convert
-- @return string: the binary digits of the number, between "db" and "db"
function M.decimal_to_binary(decimal)
  local digits = {}
  repeat
    digits[#digits + 1] = decimal & 1
    decimal = decimal >> 1
  until decimal == 0
  return "db" .. table.concat(digits):reverse() .. "db"
end

return M
