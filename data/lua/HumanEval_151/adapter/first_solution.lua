local M = {}

--- Returns the sum of the squares of the odd integers in a list of numbers.
--
-- Negative numbers and numbers that are not integers are ignored. A number
-- counts as an integer only if it has the integer subtype: floats are always
-- ignored, even those with an integral value such as `3.0`.
--
-- If the list is empty, the result is 0.
--
-- Examples:
--
--     M.double_the_difference({1, 3, 2, 0})  --> 10  (1 + 9 + 0 + 0)
--     M.double_the_difference({-1, -2, 0})   --> 0
--     M.double_the_difference({9, -2})       --> 81
--     M.double_the_difference({0})           --> 0
--
---@param numbers number[] a sequence of integers and floats
---@return integer sum the sum of the squares
function M.double_the_difference(numbers)
  local sum = 0
  for _, x in ipairs(numbers) do
    if math.type(x) == "integer" and x > 0 and x % 2 == 1 then
      sum = sum + x * x
    end
  end
  return sum
end

return M
