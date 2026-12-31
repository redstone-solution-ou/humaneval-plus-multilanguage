local M = {}

--- Returns the sum and the product of all the integers in a list.
--- The sum of an empty list is 0 and its product is 1.
---
--- Examples:
---   sum_product({})           --> 0, 1
---   sum_product({1, 2, 3, 4}) --> 10, 24
---
---@param numbers integer[]
---@return integer sum
---@return integer product
function M.sum_product(numbers)
  local sum, product = 0, 1
  for _, n in ipairs(numbers) do
    sum = sum + n
    product = product * n
  end
  return sum, product
end

return M
