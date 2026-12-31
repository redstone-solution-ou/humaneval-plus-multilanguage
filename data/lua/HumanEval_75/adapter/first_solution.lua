local M = {}

--- Counts the prime factors of n (n >= 2), with multiplicity.
local function count_prime_factors(n)
  local count = 0
  local divisor = 2
  while divisor * divisor <= n do
    while n % divisor == 0 do
      n = n // divisor
      count = count + 1
    end
    divisor = divisor + 1
  end
  if n > 1 then
    count = count + 1
  end
  return count
end

--- Reports whether a number is the product of exactly 3 prime numbers.
-- The primes do not have to be distinct.
-- `a` is always less than 100.
--
-- Example:
--   is_multiply_prime(30) --> true
--   -- 30 = 2 * 3 * 5
--
-- @param a integer the number to test
-- @return boolean true if `a` is the product of 3 primes, false otherwise
function M.is_multiply_prime(a)
  if a < 2 then
    return false
  end
  return count_prime_factors(a) == 3
end

return M
