local M = {}

--- Returns the given string without its vowels (a, e, i, o, u, in both cases).
---
--- Examples:
---   remove_vowels("")                 --> ""
---   remove_vowels("abcdef\nghijklm")  --> "bcdf\nghjklm"
---   remove_vowels("abcdef")           --> "bcdf"
---   remove_vowels("aaaaa")            --> ""
---   remove_vowels("aaBAA")            --> "B"
---   remove_vowels("zbcd")             --> "zbcd"
---
---@param text string
---@return string
function M.remove_vowels(text)
  -- The parentheses drop the second result of gsub (the match count).
  return (text:gsub("[aeiouAEIOU]", ""))
end

return M
