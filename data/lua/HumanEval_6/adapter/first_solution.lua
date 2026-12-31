local M = {}

--- Finds the deepest nesting level of one group of parentheses.
---@param group string
---@return integer
local function max_depth(group)
  local depth, deepest = 0, 0
  for paren in group:gmatch("[()]") do
    if paren == "(" then
      depth = depth + 1
      deepest = math.max(deepest, depth)
    else
      depth = depth - 1
    end
  end
  return deepest
end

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
  local depths = {}
  for group in paren_string:gmatch("[^ ]+") do
    depths[#depths + 1] = max_depth(group)
  end
  return depths
end

return M
