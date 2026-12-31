local M = {}

--- From a list of integers, remove all elements that occur more than once.
--- Keep the order of the remaining elements the same as in the input.
---
--- Examples:
---   remove_duplicates({1, 2, 3, 2, 4}) --> {1, 3, 4}
---
---@param numbers integer[]
---@return integer[]
function M.remove_duplicates(numbers)
  local counts = {}
  for _, n in ipairs(numbers) do
    counts[n] = (counts[n] or 0) + 1
  end

  local result = {}
  for _, n in ipairs(numbers) do
    if counts[n] == 1 then
      result[#result + 1] = n
    end
  end
  return result
end

return M
