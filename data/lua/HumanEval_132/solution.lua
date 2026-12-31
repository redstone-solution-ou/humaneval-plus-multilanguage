local M = {}

--- Takes a string that contains only square brackets.
--- Returns true if and only if there is a valid subsequence of brackets
--- where at least one bracket in the subsequence is nested.
---
--- Examples:
---
---     is_nested("[[]]") --> true
---     is_nested("[]]]]]]][[[[[]") --> false
---     is_nested("[][]") --> false
---     is_nested("[]") --> false
---     is_nested("[[][]]") --> true
---     is_nested("[[]][[") --> true
---
---@param brackets string
---@return boolean
function M.is_nested(brackets)
  -- A subsequence need not be contiguous: a nested valid subsequence exists
  -- if and only if "[[]]" is a subsequence, that is, two closing brackets
  -- come after the second opening bracket.
  local first = brackets:find("[", 1, true)
  local second = first and brackets:find("[", first + 1, true)
  if not second then
    return false
  end
  local close = brackets:find("]", second + 1, true)
  return close ~= nil and brackets:find("]", close + 1, true) ~= nil
end

return M
