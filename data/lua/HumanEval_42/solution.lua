local M = {}

--- Return a new list with each element of `numbers` incremented by 1.
---
--- Examples:
---   incr_list({1, 2, 3})
---     --> {2, 3, 4}
---   incr_list({5, 3, 5, 2, 3, 3, 9, 0, 123})
---     --> {6, 4, 6, 3, 4, 4, 10, 1, 124}
---
---@param numbers number[]
---@return number[]
function M.incr_list(numbers)
  local result = {}
  for i, x in ipairs(numbers) do
    result[i] = x + 1
  end
  return result
end

return M
