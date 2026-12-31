local M = {}

--- Returns the list of all words of the string `s` that contain exactly `n`
--- consonants, in the order in which these words appear in `s`.
---
--- If the string `s` is empty, the function returns an empty table.
---
--- Note: you may assume that the input string contains only letters and spaces.
---
--- Examples:
---   select_words("Mary had a little lamb", 4) --> {"little"}
---   select_words("Mary had a little lamb", 3) --> {"Mary", "lamb"}
---   select_words("simple white space", 2)     --> {}
---   select_words("Hello world", 4)            --> {"world"}
---   select_words("Uncle sam", 3)              --> {"Uncle"}
---
---@param s string
---@param n integer a natural number
---@return string[]
function M.select_words(s, n)
  local result = {}
  for word in s:gmatch("%S+") do
    local _, consonants = word:gsub("[^aeiouAEIOU]", "")
    if consonants == n then
      result[#result + 1] = word
    end
  end
  return result
end

return M
