local M = {}

--- Splits a string of words separated by commas or whitespace (spaces, tabs,
--- newlines) into words, and returns an array of the words in order.
--- Consecutive separators count as one, so the result has no empty words.
--- If the string has no words, the result is an empty table.
---
--- Examples:
---   M.words_string("Hi, my name is John") --> {"Hi", "my", "name", "is", "John"}
---   M.words_string("One, two, three, four, five, six") --> {"One", "two", "three", "four", "five", "six"}
---
---@param s string
---@return string[]
function M.words_string(s)
  local words = {}
  for word in s:gmatch("[^%s,]+") do
    words[#words + 1] = word
  end
  return words
end

return M
