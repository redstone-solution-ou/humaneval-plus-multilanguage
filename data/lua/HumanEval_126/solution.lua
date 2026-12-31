local M = {}

--- Reports whether a list of numbers is sorted in ascending order.
--
-- A number may appear at most twice: if the list has more than one duplicate
-- of the same number, the result is false. Assume that there are no negative
-- numbers and that all the numbers are integers. The list is not modified.
--
-- Examples:
--   M.is_sorted({5})                   --> true
--   M.is_sorted({1, 2, 3, 4, 5})       --> true
--   M.is_sorted({1, 3, 2, 4, 5})       --> false
--   M.is_sorted({1, 2, 3, 4, 5, 6})    --> true
--   M.is_sorted({1, 2, 3, 4, 5, 6, 7}) --> true
--   M.is_sorted({1, 3, 2, 4, 5, 6, 7}) --> false
--   M.is_sorted({1, 2, 2, 3, 3, 4})    --> true
--   M.is_sorted({1, 2, 2, 2, 3, 4})    --> false
--
-- @param lst integer[] the list of non-negative integers
-- @return boolean
function M.is_sorted(lst)
  for i = 2, #lst do
    if lst[i - 1] > lst[i] then
      return false
    end
    -- In a sorted list, equal numbers are adjacent.
    if i > 2 and lst[i - 2] == lst[i] then
      return false
    end
  end
  return true
end

return M
