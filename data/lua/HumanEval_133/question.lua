local M = {}

--- Returns the sum of the squares of the numbers in the given list.
--- Each element is first rounded up to the nearest integer (its ceiling),
--- then squared. The sum of an empty list is 0.
---
--- Examples:
---   sum_squares({1, 2, 3}) --> 14
---   sum_squares({1, 4, 9}) --> 98
---   sum_squares({1, 3, 5, 7}) --> 84
---   sum_squares({1.4, 4.2, 0}) --> 29
---   sum_squares({-2.4, 1, 1}) --> 6
---
---@param numbers number[]
---@return integer
function M.sum_squares(numbers)
  error("not implemented")
end

return M
