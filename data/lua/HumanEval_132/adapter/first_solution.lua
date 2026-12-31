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
  -- A nested valid subsequence exists exactly when "[[]]" is a subsequence.
  local target = "[[]]"
  local matched = 0
  for i = 1, #brackets do
    if brackets:byte(i) == target:byte(matched + 1) then
      matched = matched + 1
      if matched == #target then
        return true
      end
    end
  end
  return false
end

return M
