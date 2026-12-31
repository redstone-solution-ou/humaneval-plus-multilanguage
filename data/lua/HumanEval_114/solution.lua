local M = {}

--- Given an array of integers `nums`, find the minimum sum of any non-empty
--- sub-array (contiguous run of elements) of `nums`.
---
--- Examples:
---
---     M.min_sub_array_sum({2, 3, 4, 1, 2, 4}) --> 1
---     M.min_sub_array_sum({-1, -2, -3})       --> -6
---
---@param nums integer[] a non-empty array of integers
---@return integer # the minimum sub-array sum
function M.min_sub_array_sum(nums)
  local best = nums[1]
  local current = nums[1]
  for i = 2, #nums do
    local x = nums[i]
    -- Extend the previous run only when it lowers the sum.
    if current < 0 then
      current = current + x
    else
      current = x
    end
    if current < best then
      best = current
    end
  end
  return best
end

return M
