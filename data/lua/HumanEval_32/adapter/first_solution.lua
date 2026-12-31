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

--- Finds a zero of a polynomial: a number `x` such that poly(xs, x) = 0,
--- within a tolerance of 1e-4 on the value of the polynomial.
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
  -- Widen the interval until the polynomial changes sign over it.
  local lo, hi = -1.0, 1.0
  local flo, fhi = poly(xs, lo), poly(xs, hi)
  while flo * fhi > 0 do
    lo, hi = lo * 2, hi * 2
    flo, fhi = poly(xs, lo), poly(xs, hi)
  end

  -- Keep the point where the polynomial is the closest to zero.
  local best, best_abs = lo, math.abs(flo)
  if math.abs(fhi) < best_abs then
    best, best_abs = hi, math.abs(fhi)
  end

  -- Bisect down to the precision of a double.
  while best_abs > 0 do
    local mid = lo + (hi - lo) / 2
    if mid <= lo or mid >= hi then
      break
    end
    local fmid = poly(xs, mid)
    if math.abs(fmid) < best_abs then
      best, best_abs = mid, math.abs(fmid)
    end
    if (fmid > 0) == (flo > 0) then
      lo = mid
    else
      hi = mid
    end
  end
  return best
end

return M
