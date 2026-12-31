local M = {}

--- Returns a new list that is identical to `list` at every position, except at
--- every third position starting from the first one (1, 4, 7, ...). The values
--- at those positions are the values of `list` at the same positions, but
--- sorted in ascending order. The input list is not modified.
---
--- The items of a list are either all numbers or all strings.
---
--- Examples:
---   M.sort_third({1, 2, 3})             --> {1, 2, 3}
---   M.sort_third({5, 6, 3, 4, 8, 9, 2}) --> {2, 6, 3, 4, 8, 9, 5}
---
---@param list number[]|string[]
---@return number[]|string[]
function M.sort_third(list)
  local thirds = {}
  for i = 1, #list, 3 do
    thirds[#thirds + 1] = list[i]
  end
  table.sort(thirds)

  local result = table.move(list, 1, #list, 1, {})
  for k, value in ipairs(thirds) do
    result[3 * k - 2] = value
  end
  return result
end

return M
