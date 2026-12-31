local M = {}

--- Given a non-empty list of integers, return the sum of all of the odd
--- elements that are in even positions.
---
--- Positions are counted from 0: the first element, `lst[1]`, is in position 0,
--- `lst[2]` is in position 1, `lst[3]` is in position 2, and so on.
---
--- Examples:
---   M.solution({5, 8, 7, 1})        --> 12
---   M.solution({3, 3, 3, 3, 3})     --> 9
---   M.solution({30, 13, 24, 321})   --> 0
---
---@param lst integer[]
---@return integer
function M.solution(lst)
  local sum = 0
  -- Positions 0, 2, 4, ... are the Lua indices 1, 3, 5, ...
  for i = 1, #lst, 2 do
    local value = lst[i]
    if value % 2 == 1 then
      sum = sum + value
    end
  end
  return sum
end

return M
