local M = {}

--- Insert a number `delimiter` between every two consecutive elements of
--- the input list `numbers`. Returns a new list.
---
--- Examples:
---   M.intersperse({}, 4)        --> {}
---   M.intersperse({1, 2, 3}, 4) --> {1, 4, 2, 4, 3}
---
---@param numbers integer[]
---@param delimiter integer
---@return integer[]
function M.intersperse(numbers, delimiter)
  local result = {}
  for i, n in ipairs(numbers) do
    if i > 1 then
      result[#result + 1] = delimiter
    end
    result[#result + 1] = n
  end
  return result
end

return M
