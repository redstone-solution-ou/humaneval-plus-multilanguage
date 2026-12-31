local M = {}

local function count_even(list)
  local count = 0
  for _, value in ipairs(list) do
    if value % 2 == 0 then
      count = count + 1
    end
  end
  return count
end

--- Determines whether it is possible to exchange elements between two lists
--- of numbers so that `lst1` becomes a list of only even numbers.
---
--- There is no limit on the number of elements exchanged between `lst1` and
--- `lst2`. If an exchange can make all the elements of `lst1` even, return
--- "YES". Otherwise, return "NO".
---
--- It is assumed that the input lists are non-empty.
---
--- Examples:
---   M.exchange({1, 2, 3, 4}, {1, 2, 3, 4}) --> "YES"
---   M.exchange({1, 2, 3, 4}, {1, 5, 3, 4}) --> "NO"
---
---@param lst1 integer[]
---@param lst2 integer[]
---@return string
function M.exchange(lst1, lst2)
  if count_even(lst1) + count_even(lst2) >= #lst1 then
    return "YES"
  end
  return "NO"
end

return M
