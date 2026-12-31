local M = {}

--- Returns the product of the unit digits of two integers.
--
-- The unit digit of an integer `n` is `n % 10`, with the floored modulo of
-- Lua, so it is always between 0 and 9, also when `n` is negative.
-- Assume the input is always valid.
--
-- Examples:
--
--     M.multiply(148, 412)   --> 16
--     M.multiply(19, 28)     --> 72
--     M.multiply(2020, 1851) --> 0
--     M.multiply(14, -15)    --> 20
--
---@param a integer
---@param b integer
---@return integer
function M.multiply(a, b)
  return (a % 10) * (b % 10)
end

return M
