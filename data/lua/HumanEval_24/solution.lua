local M = {}

--- For a given integer n, find the largest integer smaller than n that
--- divides n evenly.
---
--- Example:
---   M.largest_divisor(15) --> 5
---
---@param n integer an integer greater than 1
---@return integer
function M.largest_divisor(n)
  -- The largest proper divisor is n divided by its smallest prime factor.
  local d = 2
  while d <= n // d do
    if n % d == 0 then
      return n // d
    end
    d = d + 1
  end
  return 1
end

return M
