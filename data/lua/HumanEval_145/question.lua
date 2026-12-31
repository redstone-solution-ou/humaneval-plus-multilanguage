local M = {}

--- Sorts the given list of integers in ascending order according to the sum
--- of their digits, and returns the result as a new list.
---
--- The first digit of a negative number counts as negative: for example, the
--- sum of the digits of -12 is -1 + 2 = 1.
---
--- Note: if there are several items with the same sum of their digits,
--- order them based on their index in the original list.
---
--- For example:
---
---     order_by_points({1, 11, -1, -11, -12}) --> {-1, -11, 1, -12, 11}
---     order_by_points({}) --> {}
---
---@param nums integer[]
---@return integer[]
function M.order_by_points(nums)
  error("not implemented")
end

return M
