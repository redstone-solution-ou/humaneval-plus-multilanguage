local M = {}

--- Evaluates the polynomial with coefficients `xs` at the point `x`.
--- Returns xs[1] + xs[2] * x + xs[3] * x^2 + ... + xs[n] * x^(n - 1).
---@param xs integer[]
---@param x number
---@return number
local function poly(xs, x)
  local sum = 0.0
  for i, coeff in ipairs(xs) do
    sum = sum + coeff * x ^ (i - 1)
  end
  return sum
end

--- Finds a zero of a polynomial: a number `x` such that poly(xs, x) = 0.
---
--- `xs` holds the coefficients of the polynomial, from the constant term up.
--- Returns only one zero, even if there are many.
--- `xs` always has an even number of coefficients, and its last coefficient
--- (the one of the highest power) is not zero, which guarantees a solution.
---
--- Examples:
---   -- f(x) = 1 + 2x
---   string.format("%.2f", M.find_zero({1, 2}))           --> "-0.50"
---   -- (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
---   string.format("%.2f", M.find_zero({-6, 11, -6, 1}))  --> "1.00"
---@param xs integer[]
---@return number
function M.find_zero(xs)
  error("not implemented")
end

return M
