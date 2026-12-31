local M = {}

--- Returns the sum of the magnitudes of the integers in `arr`, multiplied by
--- the product of the signs of all the integers, where each sign is 1, -1 or 0.
--- Returns nil when `arr` is empty.
---
--- Examples:
---   M.prod_signs({1, 2, 2, -4}) --> -9
---   M.prod_signs({0, 1})        --> 0
---   M.prod_signs({})            --> nil
---
---@param arr integer[]
---@return integer|nil
function M.prod_signs(arr)
  if #arr == 0 then
    return nil
  end
  local sum, sign = 0, 1
  for _, x in ipairs(arr) do
    if x == 0 then
      return 0
    elseif x < 0 then
      sign = -sign
      sum = sum - x
    else
      sum = sum + x
    end
  end
  return sign * sum
end

return M
