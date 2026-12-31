local M = {}

--- Return only the positive numbers in the list, in their original order.
---
--- Examples:
---   get_positive({-1, 2, -4, 5, 6})
---     --> {2, 5, 6}
---   get_positive({5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10})
---     --> {5, 3, 2, 3, 9, 123, 1}
---
---@param numbers number[]
---@return number[]
function M.get_positive(numbers)
  local result = {}
  for _, x in ipairs(numbers) do
    if x > 0 then
      result[#result + 1] = x
    end
  end
  return result
end

return M
