local M = {}

--- From a supplied list of numbers (of length at least two), select the two that
--- are the closest to each other and return them in order (smaller number, larger
--- number). If several pairs are equally close, the pair that comes first in the
--- list is returned (compare the position of the first element of the pairs, then
--- the position of the second element).
---
--- Examples:
---   find_closest_elements({1.0, 2.0, 3.0, 4.0, 5.0, 2.2})  --> 2.0, 2.2
---   find_closest_elements({1.0, 2.0, 3.0, 4.0, 5.0, 2.0})  --> 2.0, 2.0
---
---@param numbers number[]
---@return number smaller
---@return number larger
function M.find_closest_elements(numbers)
  local best, smaller, larger
  for i = 1, #numbers - 1 do
    for j = i + 1, #numbers do
      local a, b = numbers[i], numbers[j]
      local distance = math.abs(a - b)
      if best == nil or distance < best then
        best = distance
        if a <= b then
          smaller, larger = a, b
        else
          smaller, larger = b, a
        end
      end
    end
  end
  return smaller, larger
end

return M
