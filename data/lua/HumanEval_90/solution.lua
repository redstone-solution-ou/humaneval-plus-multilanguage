local M = {}

--- Returns the 2nd smallest element of a list of integers.
--- Equal elements count only once.
--- Returns nil if there is no such element.
---
--- Examples:
---   next_smallest({1, 2, 3, 4, 5}) == 2
---   next_smallest({5, 1, 4, 3, 2}) == 2
---   next_smallest({}) == nil
---   next_smallest({1, 1}) == nil
---
---@param numbers integer[]
---@return integer|nil
function M.next_smallest(numbers)
  local smallest, second
  for _, n in ipairs(numbers) do
    if smallest == nil or n < smallest then
      smallest, second = n, smallest
    elseif n > smallest and (second == nil or n < second) then
      second = n
    end
  end
  return second
end

return M
