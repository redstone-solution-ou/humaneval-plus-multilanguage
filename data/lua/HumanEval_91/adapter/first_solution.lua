local M = {}

--- You'll be given a string of words, and your task is to count the number
--- of boredoms. A boredom is a sentence that starts with the word "I".
--- Sentences are delimited by '.', '?' or '!'.
---
--- For example:
---
---     is_bored("Hello world") --> 0
---     is_bored("The sky is blue. The sun is shining. I love this weather") --> 1
---
---@param s string
---@return integer
function M.is_bored(s)
  local count = 0
  -- The first sentence has no delimiter before it.
  if s:sub(1, 2) == "I " then
    count = 1
  end
  -- Every other sentence follows a delimiter and optional whitespace.
  for _ in s:gmatch("[.?!]%s*I ") do
    count = count + 1
  end
  return count
end

return M
