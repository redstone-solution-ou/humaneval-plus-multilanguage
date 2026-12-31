local M = {}

--- Given a list of integers, return a new list in strange order.
--- Strange sorting is when you start with the minimum value, then the maximum
--- of the remaining integers, then the minimum, and so on.
---
--- Examples:
---   M.strange_sort_list({1, 2, 3, 4}) --> {1, 4, 2, 3}
---   M.strange_sort_list({5, 5, 5, 5}) --> {5, 5, 5, 5}
---   M.strange_sort_list({}) --> {}
---
---@param lst integer[]
---@return integer[]
function M.strange_sort_list(lst)
  local sorted = table.move(lst, 1, #lst, 1, {})
  table.sort(sorted)

  local result = {}
  local low, high = 1, #sorted
  local take_min = true
  while low <= high do
    if take_min then
      result[#result + 1] = sorted[low]
      low = low + 1
    else
      result[#result + 1] = sorted[high]
      high = high - 1
    end
    take_min = not take_min
  end
  return result
end

return M
