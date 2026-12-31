local M = {}

--- Performs a binary XOR on two strings `a` and `b` that consist only of
--- the characters "1" and "0", and returns the result, also as a string.
---
--- Examples:
---   string_xor("010", "110") --> "100"
---
---@param a string
---@param b string
---@return string
function M.string_xor(a, b)
  local digits = {}
  for i = 1, math.min(#a, #b) do
    digits[i] = a:byte(i) == b:byte(i) and "0" or "1"
  end
  return table.concat(digits)
end

return M
