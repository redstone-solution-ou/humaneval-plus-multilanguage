local M = {}

--- Return true if a given number is prime, and false otherwise.
---
--- Examples:
---   is_prime(6)     --> false
---   is_prime(101)   --> true
---   is_prime(11)    --> true
---   is_prime(13441) --> true
---   is_prime(61)    --> true
---   is_prime(4)     --> false
---   is_prime(1)     --> false
---
---@param n integer
---@return boolean
function M.is_prime(n)
  if n < 2 then
    return false
  end
  if n < 4 then
    return true
  end
  if n % 2 == 0 or n % 3 == 0 then
    return false
  end
  local d = 5
  while d <= n // d do
    if n % d == 0 or n % (d + 2) == 0 then
      return false
    end
    d = d + 6
  end
  return true
end

return M
