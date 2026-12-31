local M = {}

local function is_prime(n)
  if n < 2 then
    return false
  end
  if n < 4 then
    return true
  end
  if n % 2 == 0 then
    return false
  end
  local d = 3
  while d <= n // d do
    if n % d == 0 then
      return false
    end
    d = d + 2
  end
  return true
end

--- Returns the value of `x` if `n` is a prime number, and the value of `y`
--- otherwise.
---
--- Examples:
---   M.x_or_y(7, 34, 12) --> 34
---   M.x_or_y(15, 8, 5) --> 5
---
---@param n integer
---@param x integer
---@param y integer
---@return integer
function M.x_or_y(n, x, y)
  if is_prime(n) then
    return x
  end
  return y
end

return M
