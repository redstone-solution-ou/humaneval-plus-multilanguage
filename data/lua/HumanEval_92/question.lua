local M = {}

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
  error("not implemented")
end

return M
