local M = {}

local function has_even_digit(n)
  while n > 0 do
    if n % 2 == 0 then
      return true
    end
    n = n // 10
  end
  return false
end

--- Given a list of positive integers `x`, returns a sorted list of all
--- elements that do not contain any even digit.
---
--- Note: the returned list is sorted in increasing order.
---
--- For example:
---
---     unique_digits({15, 33, 1422, 1})    --> {1, 15, 33}
---     unique_digits({152, 323, 1422, 10}) --> {}
---
---@param x integer[]
---@return integer[]
function M.unique_digits(x)
  local result = {}
  for _, n in ipairs(x) do
    if not has_even_digit(n) then
      result[#result + 1] = n
    end
  end
  table.sort(result)
  return result
end

return M
