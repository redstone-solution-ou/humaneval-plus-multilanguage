local M = {}

--- Return the list of prime factors of the given integer, from smallest to largest.
-- Each factor is listed as many times as it appears in the factorization,
-- so the product of all the factors is equal to the input number.
--
--     factorize(8)  --> {2, 2, 2}
--     factorize(25) --> {5, 5}
--     factorize(70) --> {2, 5, 7}
--
---@param n integer
---@return integer[]
function M.factorize(n)
  local factors = {}
  local divisor = 2
  -- Compare with a division, because divisor * divisor could overflow.
  while divisor <= n // divisor do
    if n % divisor == 0 then
      factors[#factors + 1] = divisor
      n = n // divisor
    else
      divisor = divisor + 1
    end
  end
  if n > 1 then
    factors[#factors + 1] = n
  end
  return factors
end

return M
