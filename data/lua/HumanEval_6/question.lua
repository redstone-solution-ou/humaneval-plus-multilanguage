local M = {}

--- Finds the deepest nesting level of each group of parentheses.
---
--- The input is a string that holds multiple groups of nested parentheses,
--- separated by spaces. For each group, the result holds the deepest level of
--- nesting of its parentheses. For example, `(()())` has a maximum of two
--- levels of nesting, while `((()))` has three.
---
--- Example:
---   M.parse_nested_parens("(()()) ((())) () ((())()())") --> {2, 3, 1, 3}
---
---@param paren_string string groups of nested parentheses, separated by spaces
---@return integer[] depths the deepest nesting level of each group, in order
function M.parse_nested_parens(paren_string)
  error("not implemented")
end

return M
