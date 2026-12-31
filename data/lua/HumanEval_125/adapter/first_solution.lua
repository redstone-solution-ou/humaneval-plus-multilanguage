local M = {}

-- Returns the list of the matches of `pattern` in `txt`.
local function collect(txt, pattern)
  local words = {}
  for word in txt:gmatch(pattern) do
    words[#words + 1] = word
  end
  return words
end

--- Splits a string of words, or counts some of its letters.
---
--- * If `txt` contains a space, returns the list of its words, split on
---   whitespace.
--- * Otherwise, if `txt` contains a comma, returns the list of its words, split
---   on commas (any other whitespace also separates words).
--- * Otherwise, returns the number of lower-case letters of `txt` that have an
---   odd position in the alphabet, where "a" is at position 0, "b" is at
---   position 1, ... and "z" is at position 25.
---
--- Consecutive separators count as one, and the list never contains empty
--- strings.
---
--- Examples:
---
---     split_words("Hello world!")  --> {"Hello", "world!"}
---     split_words("Hello,world!")  --> {"Hello", "world!"}
---     split_words("abcdef")        --> 3
---
---@param txt string
---@return string[]|integer
function M.split_words(txt)
  if txt:find(" ", 1, true) then
    return collect(txt, "%S+")
  end
  if txt:find(",", 1, true) then
    return collect(txt, "[^,%s]+")
  end
  local _, count = txt:gsub("[bdfhjlnprtvxz]", "")
  return count
end

return M
