local M = {}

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
  error("not implemented")
end

return M
