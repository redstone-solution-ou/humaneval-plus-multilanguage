local M = {}

--- Checks whether a string of brackets is balanced.
---
--- `brackets` is a string of "(" and ")".
--- Returns true if every opening bracket has a corresponding closing bracket,
--- and false otherwise.
---
--- Examples:
---
---     M.correct_bracketing("(")      --> false
---     M.correct_bracketing("()")     --> true
---     M.correct_bracketing("(()())") --> true
---     M.correct_bracketing(")(()")   --> false
---
---@param brackets string
---@return boolean
function M.correct_bracketing(brackets)
  local depth = 0
  for bracket in brackets:gmatch("[()]") do
    if bracket == "(" then
      depth = depth + 1
    else
      depth = depth - 1
      if depth < 0 then
        return false
      end
    end
  end
  return depth == 0
end

return M
