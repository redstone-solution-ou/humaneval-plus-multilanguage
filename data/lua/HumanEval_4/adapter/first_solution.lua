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
  local count = #numbers

  local sum = 0.0
  for _, x in ipairs(numbers) do
    sum = sum + x
  end
  local mean = sum / count

  local deviation = 0.0
  for _, x in ipairs(numbers) do
    deviation = deviation + math.abs(x - mean)
  end
  return deviation / count
end

return M
