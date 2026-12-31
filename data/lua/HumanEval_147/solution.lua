local M = {}

-- Number of ways to choose 3 items out of m.
local function choose3(m)
  return m * (m - 1) * (m - 2) // 6
end

--- Counts the triples of a generated array whose sum is a multiple of 3.
--
-- You are given a positive integer n. Consider the integer array a of length n
-- where, for each i (1 <= i <= n), a[i] = i * i - i + 1.
-- Return the number of triples (a[i], a[j], a[k]) with i < j < k such that
-- a[i] + a[j] + a[k] is a multiple of 3.
--
-- Example:
--   get_max_triples(5) --> 1
--   Explanation:
--   a = {1, 3, 7, 13, 21}
--   The only valid triple is (1, 7, 13).
--
---@param n integer
---@return integer
function M.get_max_triples(n)
  -- a[i] % 3 is 0 when i % 3 == 2, and 1 otherwise. The sum of a triple is
  -- a multiple of 3 only when its three remainders are equal.
  local zeros = (n + 1) // 3
  local ones = n - zeros
  return choose3(zeros) + choose3(ones)
end

return M
