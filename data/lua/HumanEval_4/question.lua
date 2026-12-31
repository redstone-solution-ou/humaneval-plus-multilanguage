local M = {}

--- For a given list of input numbers, calculate the Mean Absolute Deviation
--- around the mean of this dataset.
--- Mean Absolute Deviation is the average absolute difference between each
--- element and a centerpoint (mean in this case):
--- MAD = average | x - x_mean |
---
--- Example:
---   M.mean_absolute_deviation({1.0, 2.0, 3.0, 4.0}) --> 1.0
---
---@param numbers number[] a non-empty sequence of floats
---@return number
function M.mean_absolute_deviation(numbers)
  error("not implemented")
end

return M
