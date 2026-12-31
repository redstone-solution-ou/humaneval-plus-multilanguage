local M = {}

--- Returns the largest prime factor of `n`.
-- Assumes that `n > 1` and that `n` is not a prime.
--
-- Examples:
--   M.largest_prime_factor(13195) --> 29
--   M.largest_prime_factor(2048)  --> 2
--
-- @param n integer the number to factor
-- @return integer the largest prime factor of `n`
function M.largest_prime_factor(n)
  local largest = 1
  local factor = 2
  while factor <= n // factor do
    if n % factor == 0 then
      largest = factor
      n = n // factor
    else
      factor = factor + 1
    end
  end
  -- What remains is a prime that is at least as large as every factor removed.
  if n > 1 then
    largest = n
  end
  return largest
end

return M
