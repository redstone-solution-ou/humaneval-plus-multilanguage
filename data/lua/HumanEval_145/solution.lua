local M = {}

-- Returns the sum of the decimal digits of n. The first digit of a negative
-- number counts as negative.
local function digit_sum(n)
  local sum = 0
  for sign, digit in string.format("%d", n):gmatch("(%-?)(%d)") do
    local value = math.tointeger(tonumber(digit))
    if sign == "-" then
      value = -value
    end
    sum = sum + value
  end
  return sum
end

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
  -- table.sort is not stable, so the original index breaks the ties.
  local items = {}
  for i, n in ipairs(nums) do
    items[i] = { value = n, points = digit_sum(n), index = i }
  end
  table.sort(items, function(a, b)
    if a.points ~= b.points then
      return a.points < b.points
    end
    return a.index < b.index
  end)

  local result = {}
  for i, item in ipairs(items) do
    result[i] = item.value
  end
  return result
end

return M
