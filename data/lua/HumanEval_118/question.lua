local M = {}

--- Finds the vowel closest to the right end of a word that stands directly
--- between two consonants (case sensitive).
---
--- Vowels at the beginning and at the end of the word don't count. Returns an
--- empty string if no vowel meets the condition.
---
--- You may assume that the word contains English letters only.
---
--- Examples:
---   M.get_closest_vowel("yogurt") --> "u"
---   M.get_closest_vowel("FULL")   --> "U"
---   M.get_closest_vowel("quick")  --> ""
---   M.get_closest_vowel("ab")     --> ""
---
---@param word string
---@return string
function M.get_closest_vowel(word)
  error("not implemented")
end

return M
