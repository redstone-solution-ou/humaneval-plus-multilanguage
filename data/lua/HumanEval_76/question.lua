local M = {}

--- Reports whether `x` is a simple power of `n`.
--
-- `x` is a simple power of `n` if `n^k == x` for some integer `k >= 0`.
-- Both arguments are 64-bit integers and may be zero or negative.
-- The result must be exact over the whole integer range.
--
-- For example:
--
--     M.is_simple_power(1, 4) --> true
--     M.is_simple_power(2, 2) --> true
--     M.is_simple_power(8, 2) --> true
--     M.is_simple_power(3, 2) --> false
--     M.is_simple_power(3, 1) --> false
--     M.is_simple_power(5, 3) --> false
--
---@param x integer
---@param n integer
---@return boolean
function M.is_simple_power(x, n)
  error("not implemented")
end

return M
