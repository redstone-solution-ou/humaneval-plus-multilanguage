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
  error("not implemented")
end

return M
