local M = {}

--- Returns the characters of a word in ascending order of code point.
local function sort_word(word)
  local codes = {}
  for _, code in utf8.codes(word) do
    codes[#codes + 1] = code
  end
  table.sort(codes)
  for i, code in ipairs(codes) do
    codes[i] = utf8.char(code)
  end
  return table.concat(codes)
end

--- Returns an ordered version of a string.
---
--- In the ordered version, every word (words are separated by spaces) is
--- replaced by a new word whose characters are arranged in ascending order
--- of their character code (ASCII value, or code point for UTF-8 text).
---
--- Note: the order of the words and the blank spaces of the sentence are kept.
---
--- Examples:
---   M.anti_shuffle("Hi")             --> "Hi"
---   M.anti_shuffle("hello")          --> "ehllo"
---   M.anti_shuffle("Hello World!!!") --> "Hello !!!Wdlor"
---
---@param s string
---@return string
function M.anti_shuffle(s)
  -- The parentheses drop the second result of gsub (the match count).
  return (s:gsub("[^ ]+", sort_word))
end

return M
