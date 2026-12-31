local M = {}

local VALUES = {
  zero = 0,
  one = 1,
  two = 2,
  three = 3,
  four = 4,
  five = 5,
  six = 6,
  seven = 7,
  eight = 8,
  nine = 9,
}

--- Sorts a space-delimited string of number words from smallest to largest.
--
-- Valid words are "zero", "one", "two", "three", "four", "five", "six",
-- "seven", "eight" and "nine".
--
-- Example:
--   M.sort_numbers("three one five") --> "one three five"
--
---@param numbers string space-delimited number words
---@return string sorted the same words, sorted by value and joined with single spaces
function M.sort_numbers(numbers)
  local words = {}
  for word in numbers:gmatch("%S+") do
    words[#words + 1] = word
  end
  table.sort(words, function(a, b)
    return VALUES[a] < VALUES[b]
  end)
  return table.concat(words, " ")
end

return M
