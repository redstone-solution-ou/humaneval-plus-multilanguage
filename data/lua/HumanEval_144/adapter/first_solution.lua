local M = {}

local function gcd(a, b)
  while b ~= 0 do
    a, b = b, a % b
  end
  return a
end

-- Divides both integers by their greatest common divisor.
local function reduce(a, b)
  local g = gcd(a, b)
  return a // g, b // g
end

local function parse_fraction(s)
  local num, den = s:match("^%s*(%d+)%s*/%s*(%d+)%s*$")
  return math.tointeger(tonumber(num)), math.tointeger(tonumber(den))
end

--- Reports whether the product of two fractions is a whole number.
---
--- Both `x` and `n` are string representations of a fraction, in the format
--- `<numerator>/<denominator>`, where both the numerator and the denominator
--- are positive whole numbers.
---
--- You can assume that `x` and `n` are valid fractions, and that they do not
--- have zero as denominator.
---
--- Examples:
---
---     simplify("1/5", "5/1")   --> true
---     simplify("1/6", "2/1")   --> false
---     simplify("7/10", "10/2") --> false
---
---@param x string the first fraction
---@param n string the second fraction
---@return boolean whole true if x * n evaluates to a whole number, false otherwise
function M.simplify(x, n)
  local a, b = parse_fraction(x)
  local c, d = parse_fraction(n)
  -- Cancel the common factors instead of multiplying, so that large values
  -- cannot overflow a 64-bit integer.
  a, b = reduce(a, b)
  a, d = reduce(a, d)
  c, b = reduce(c, b)
  c, d = reduce(c, d)
  return b == 1 and d == 1
end

return M
