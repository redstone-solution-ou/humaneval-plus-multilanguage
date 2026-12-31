local M = {}

--- Return 2^n modulo p (be aware of numerics: 2^n itself may not fit in an integer).
---
--- Examples:
---   M.modp(3, 5)      --> 3
---   M.modp(1101, 101) --> 2
---   M.modp(0, 101)    --> 1
---   M.modp(3, 11)     --> 8
---   M.modp(100, 101)  --> 1
---
---@param n integer the exponent, n >= 0
---@param p integer the modulus, p >= 1
---@return integer
function M.modp(n, p)
  local result = 1 % p
  local base = 2 % p
  while n > 0 do
    if n % 2 == 1 then
      result = result * base % p
    end
    base = base * base % p
    n = n // 2
  end
  return result
end

return M
