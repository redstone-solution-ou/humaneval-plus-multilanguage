local M = {}

--- Given a positive integer n, return the count of the n-digit positive
--- integers that start or end with 1.
---
--- The result is an integer (not a float). n is small enough for the result
--- to fit in a 64-bit integer.
---@param n integer
---@return integer
function M.starts_one_ends(n)
  if n == 1 then
    return 1
  end
  -- Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
  -- The total is 18 * 10^(n-2), computed with integers only.
  local count = 18
  for _ = 3, n do
    count = count * 10
  end
  return count
end

return M
