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
  local depth = 0
  for i = 1, #brackets do
    local ch = brackets:sub(i, i)
    if ch == "<" then
      depth = depth + 1
    elseif ch == ">" then
      depth = depth - 1
      if depth < 0 then
        return false
      end
    end
  end
  return depth == 0
end

return M
