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
  error("not implemented")
end

return M
