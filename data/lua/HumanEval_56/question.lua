local M = {}

--- Checks whether a string of angle brackets is correctly balanced.
--
-- `brackets` is a string of "<" and ">".
-- Returns true if every opening bracket has a corresponding closing bracket,
-- and false otherwise.
--
-- Examples:
--
--   correct_bracketing("<")      --> false
--   correct_bracketing("<>")     --> true
--   correct_bracketing("<<><>>") --> true
--   correct_bracketing("><<>")   --> false
--
---@param brackets string
---@return boolean
function M.correct_bracketing(brackets)
  error("not implemented")
end

return M
