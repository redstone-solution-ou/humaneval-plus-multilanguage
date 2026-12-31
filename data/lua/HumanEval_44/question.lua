local M = {}

--- Change the numerical base of the non-negative integer `x` to `base`.
-- Return the string representation after the conversion.
-- Base numbers are less than 10.
--
-- Examples:
--   change_base(8, 3) --> "22"
--   change_base(8, 2) --> "1000"
--   change_base(7, 2) --> "111"
--
-- @param x integer the number to convert
-- @param base integer the target base
-- @return string the digits of `x` in base `base`
function M.change_base(x, base)
  error("not implemented")
end

return M
