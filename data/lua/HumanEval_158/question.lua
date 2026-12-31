local M = {}

--- Returns the word with the maximum number of unique characters.
---
--- The list `words` contains different words. If several words have the maximum
--- number of unique characters, returns the one that comes first in
--- lexicographical order. The words are UTF-8 strings, and a character is a
--- Unicode code point.
---
--- Examples:
---
---     M.find_max({"name", "of", "string"}) --> "string"
---     M.find_max({"name", "enam", "game"}) --> "enam"
---     M.find_max({"aaaaaaa", "bb", "cc"}) --> "aaaaaaa"
---
---@param words string[] a non-empty list of words
---@return string
function M.find_max(words)
  error("not implemented")
end

return M
