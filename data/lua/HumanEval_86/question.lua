local M = {}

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
  error("not implemented")
end

return M
