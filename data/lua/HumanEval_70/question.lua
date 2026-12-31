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
  error("not implemented")
end

return M
