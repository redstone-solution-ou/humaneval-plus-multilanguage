local M = {}

--- Returns the number of vowels in a word.
-- The vowels are 'a', 'e', 'i', 'o' and 'u', in lower or upper case.
-- Here, 'y' is also a vowel, but only when it is at the end of the word.
--
-- Examples:
--   M.vowels_count("abcde") --> 2
--   M.vowels_count("ACEDY") --> 3
--
---@param s string the word
---@return integer count the number of vowels in the word
function M.vowels_count(s)
  local _, count = s:gsub("[aeiouAEIOU]", "")
  if s:find("[yY]$") then
    count = count + 1
  end
  return count
end

return M
