local M = {}

local NUMERALS = {
  { 1000, "m" },
  { 900, "cm" },
  { 500, "d" },
  { 400, "cd" },
  { 100, "c" },
  { 90, "xc" },
  { 50, "l" },
  { 40, "xl" },
  { 10, "x" },
  { 9, "ix" },
  { 5, "v" },
  { 4, "iv" },
  { 1, "i" },
}

--- Converts a positive integer to its roman numeral equivalent, in lowercase.
---
--- Restrictions: 1 <= number <= 1000
---
--- Examples:
---   M.int_to_mini_roman(19)  --> "xix"
---   M.int_to_mini_roman(152) --> "clii"
---   M.int_to_mini_roman(426) --> "cdxxvi"
---
---@param number integer the integer to convert
---@return string roman the lowercase roman numeral
function M.int_to_mini_roman(number)
  local parts = {}
  for _, numeral in ipairs(NUMERALS) do
    local value, symbol = numeral[1], numeral[2]
    parts[#parts + 1] = symbol:rep(number // value)
    number = number % value
  end
  return table.concat(parts)
end

return M
