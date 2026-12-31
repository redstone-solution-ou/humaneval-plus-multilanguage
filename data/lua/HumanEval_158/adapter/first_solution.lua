local M = {}

local function count_unique(word)
  local seen = {}
  local count = 0
  for _, code in utf8.codes(word) do
    if not seen[code] then
      seen[code] = true
      count = count + 1
    end
  end
  return count
end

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
  local best
  local best_count = -1
  for _, word in ipairs(words) do
    local count = count_unique(word)
    if count > best_count or (count == best_count and word < best) then
      best = word
      best_count = count
    end
  end
  return best
end

return M
