local M = {}

--- Transforms the entries of a list of integers and returns their sum.
--
-- Indexes are counted from 0 here: the first entry, `lst[1]`, has index 0,
-- the second entry, `lst[2]`, has index 1, and so on.
--
-- * If the index of an entry is a multiple of 3, the entry is squared.
-- * If the index is a multiple of 4 and not a multiple of 3, the entry is cubed.
-- * Otherwise, the entry is left unchanged.
--
-- The function returns the sum of all the resulting entries, as an integer.
-- The sum fits in a 64-bit integer.
--
-- Examples:
--   M.sum_squares({1, 2, 3})            --> 6
--   M.sum_squares({})                   --> 0
--   M.sum_squares({-1, -5, 2, -1, -5})  --> -126
--
---@param lst integer[]
---@return integer
function M.sum_squares(lst)
  error("not implemented")
end

return M
