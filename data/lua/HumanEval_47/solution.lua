local M = {}

--- Return the median of the elements in the list `numbers`.
---
--- The list is a non-empty sequence of numbers, in any order. When it has an
--- even number of elements, the median is the mean of the two middle elements.
---
--- Examples:
---   median({3, 1, 2, 4, 5}) --> 3
---   median({-10, 4, 6, 1000, 10, 20}) --> 8.0
---
---@param numbers number[]
---@return number
function M.median(numbers)
  local sorted = table.move(numbers, 1, #numbers, 1, {})
  table.sort(sorted)
  local n = #sorted
  local mid = n // 2
  if n % 2 == 1 then
    return sorted[mid + 1]
  end
  return (sorted[mid] + sorted[mid + 1]) / 2
end

return M
