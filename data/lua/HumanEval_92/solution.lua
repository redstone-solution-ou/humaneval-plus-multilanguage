local M = {}

-- Returns true if a + b == c, without a false match on integer overflow.
local function is_sum(a, b, c)
  local s = a + b
  if ((a ~ s) & (b ~ s)) < 0 then
    return false -- a + b does not fit in 64 bits
  end
  return s == c
end

--- Takes 3 numbers.
-- Returns true if one of the numbers is equal to the sum of the other two, and
-- all numbers are integers. Returns false in any other case.
--
-- A number is an integer only if its subtype is integer (`math.type`): a float
-- with an integral value, such as 3.0, is not an integer. The sums are
-- mathematical sums: a sum that does not fit in 64 bits is equal to none of the
-- numbers.
--
-- Examples:
--   M.any_int(5, 2, 7)       --> true
--   M.any_int(3, 2, 2)       --> false
--   M.any_int(3, -2, 1)      --> true
--   M.any_int(3.6, -2.2, 2)  --> false
--
---@param x number
---@param y number
---@param z number
---@return boolean
function M.any_int(x, y, z)
  if math.type(x) ~= "integer"
    or math.type(y) ~= "integer"
    or math.type(z) ~= "integer" then
    return false
  end
  return is_sum(x, y, z) or is_sum(x, z, y) or is_sum(y, z, x)
end

return M
