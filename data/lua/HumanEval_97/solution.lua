local M = {}

--- Complete the function that takes two integers and returns
--- the product of their unit digits.
--- Assume the input is always valid.
---
--- Examples:
---
---     M.multiply(148, 412) should return 16.
---     M.multiply(19, 28) should return 72.
---     M.multiply(2020, 1851) should return 0.
---     M.multiply(14, -15) should return 20.
---
---@param a integer
---@param b integer
---@return integer
function M.multiply(a, b)
  -- math.fmod truncates toward zero on integers, so the unit digit of a
  -- negative integer is the one of its absolute value (also for math.mininteger).
  return math.abs(math.fmod(a, 10)) * math.abs(math.fmod(b, 10))
end

return M
