local M = {}

--- Returns a new list that has the same values as `list` at the even positions
--- (2, 4, 6, ...), while its values at the odd positions (1, 3, 5, ...) are the
--- values of the odd positions of `list`, sorted in ascending order.
---
--- Positions are the usual 1-based Lua positions. The name of the function comes
--- from 0-based indexing, where the sorted positions are the even ones
--- (0, 2, 4, ...). The input list is not modified.
---
--- Examples:
---   M.sort_even({1, 2, 3})     --> {1, 2, 3}
---   M.sort_even({5, 6, 3, 4})  --> {3, 6, 5, 4}
---
---@param list number[]
---@return number[]
function M.sort_even(list)
  local sorted = {}
  for i = 1, #list, 2 do
    sorted[#sorted + 1] = list[i]
  end
  table.sort(sorted)

  local result = {}
  for i = 1, #list do
    if i % 2 == 1 then
      result[i] = sorted[(i + 1) // 2]
    else
      result[i] = list[i]
    end
  end
  return result
end

return M
