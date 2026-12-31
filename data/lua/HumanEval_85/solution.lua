local M = {}

--- Given a non-empty sequence of integers `lst`, add the even elements that are
--- at even positions (positions start at 1, as usual in Lua: the 2nd element,
--- the 4th element, and so on). The result is 0 if there are no such elements.
---
--- Examples:
---   M.add({4, 2, 6, 7}) --> 2
---
---@param lst integer[]
---@return integer
function M.add(lst)
  local sum = 0
  for i = 2, #lst, 2 do
    if lst[i] % 2 == 0 then
      sum = sum + lst[i]
    end
  end
  return sum
end

return M
