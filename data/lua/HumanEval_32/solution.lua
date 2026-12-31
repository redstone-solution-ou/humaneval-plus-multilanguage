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
  local tol = 1e-5
  local function finite(v)
    return v == v and v ~= math.huge and v ~= -math.huge
  end

  -- Newton's method from 0: it converges to a zero near the origin, where
  -- the polynomial can be evaluated accurately.
  local dxs = {}
  for i = 2, #xs do
    dxs[i - 1] = xs[i] * (i - 1.0)
  end
  local x = 0.0
  for _ = 1, 1000 do
    local fx = poly(xs, x)
    if not finite(fx) or math.abs(fx) < tol then
      break
    end
    x = x - fx / poly(dxs, x)
    if not finite(x) then
      break
    end
  end
  if finite(x) and math.abs(poly(xs, x)) < tol then
    return x
  end

  -- Fallback: bisect every sign change between sample points, from the
  -- origin outwards, and keep the point where the polynomial is the
  -- closest to zero.
  local points = {}
  for k = 64, -40, -1 do
    points[#points + 1] = -(2.0 ^ k)
  end
  points[#points + 1] = 0.0
  for k = -40, 64 do
    points[#points + 1] = 2.0 ^ k
  end

  local best, best_abs = 0.0, math.huge
  local function consider(p, fp)
    if finite(fp) and math.abs(fp) < best_abs then
      best, best_abs = p, math.abs(fp)
    end
  end

  local function bisect(lo, hi, flo)
    while best_abs > 0 do
      local mid = lo + (hi - lo) / 2
      if mid <= lo or mid >= hi then
        break
      end
      local fmid = poly(xs, mid)
      consider(mid, fmid)
      if (fmid > 0) == (flo > 0) then
        lo = mid
      else
        hi = mid
      end
    end
  end

  -- Visit the intervals by increasing distance to the origin.
  local order = {}
  for i = 1, #points - 1 do
    order[#order + 1] = i
  end
  table.sort(order, function(a, b)
    local da = math.min(math.abs(points[a]), math.abs(points[a + 1]))
    local db = math.min(math.abs(points[b]), math.abs(points[b + 1]))
    if da ~= db then
      return da < db
    end
    return a < b
  end)
  for _, i in ipairs(order) do
    local lo, hi = points[i], points[i + 1]
    local flo, fhi = poly(xs, lo), poly(xs, hi)
    consider(lo, flo)
    consider(hi, fhi)
    if best_abs < tol then
      return best
    end
    if finite(flo) and finite(fhi) and (flo > 0) ~= (fhi > 0) then
      bisect(lo, hi, flo)
      if best_abs < tol then
        return best
      end
    end
  end
  return best
end

return M
