local M = {}

-- Non-negative big integers: little-endian arrays of 20-bit limbs, without
-- leading zero limbs. Zero is the empty array.
local BITS = 20
local BASE = 1 << BITS

local function trim(a)
  while #a > 0 and a[#a] == 0 do
    a[#a] = nil
  end
  return a
end

local function from_integer(n)
  local a = {}
  while n ~= 0 do
    a[#a + 1] = n & (BASE - 1)
    n = n >> BITS
  end
  return a
end

-- Converts to a 64-bit integer, modulo 2^64.
local function to_integer(a)
  local n = 0
  for i = #a, 1, -1 do
    n = (n << BITS) | a[i]
  end
  return n
end

local function multiply(a, b)
  if #a == 0 or #b == 0 then
    return {}
  end
  local r = {}
  for i = 1, #a + #b do
    r[i] = 0
  end
  for i = 1, #a do
    local carry = 0
    local x = a[i]
    for j = 1, #b do
      local v = r[i + j - 1] + x * b[j] + carry
      r[i + j - 1] = v & (BASE - 1)
      carry = v >> BITS
    end
    r[i + #b] = carry
  end
  return trim(r)
end

local function divide(a, b)
  local n = #b
  if n == 0 then
    error("division by zero")
  end
  if #a < n then
    return {}
  end
  local r = table.move(a, 1, #a, 1, {})
  local q = {}
  for i = 1, #a - n + 1 do
    q[i] = 0
  end
  local divisor = (b[n] << BITS) | (b[n - 1] or 0)
  for shift = #a - n, 0, -1 do
    local high = shift + n + 1
    local top = ((r[high] or 0) << (2 * BITS))
      | (r[high - 1] << BITS)
      | (r[high - 2] or 0)
    -- The estimate is never too small, and at most slightly too large.
    local digit = top // divisor
    local carry = 0
    for i = 1, n do
      local v = r[shift + i] - digit * b[i] + carry
      r[shift + i] = v % BASE
      carry = v // BASE
    end
    local rest = (r[high] or 0) + carry
    while rest < 0 do
      digit = digit - 1
      carry = 0
      for i = 1, n do
        local v = r[shift + i] + b[i] + carry
        r[shift + i] = v % BASE
        carry = v // BASE
      end
      rest = rest + carry
    end
    r[high] = rest
    q[shift + 1] = digit
  end
  return trim(q)
end

local function power(base, exponent)
  if #exponent == 0 then
    return { 1 }
  end
  if #base == 0 or (#base == 1 and base[1] == 1) then
    return base
  end
  local e = to_integer(exponent)
  local result = { 1 }
  while true do
    if e & 1 == 1 then
      result = multiply(result, base)
    end
    e = e >> 1
    if e == 0 then
      return result
    end
    base = multiply(base, base)
  end
end

--- Builds an algebraic expression from a list of operators and a list of
--- operands, and returns the value of this expression.
---
--- The expression is operands[1] operators[1] operands[2] operators[2] ...
---
--- The basic algebra operations:
---   "+"   addition
---   "-"   subtraction
---   "*"   multiplication
---   "//"  floor division
---   "**"  exponentiation (written `^` in Lua, but exact on integers here)
---
--- The usual precedence applies: "**" binds tightest and is right-associative,
--- then "*" and "//", then "+" and "-", which are left-associative.
---
--- Example:
---   M.do_algebra({"+", "*", "-"}, {2, 3, 4, 5})  --> 9
---   -- because 2 + 3 * 4 - 5 == 9
---
--- Notes:
---   * The length of `operators` is the length of `operands` minus one.
---   * `operands` holds non-negative integers.
---   * There is at least one operator, and there are at least two operands.
---   * The expression never divides by zero.
---   * The result is exact and fits in a 64-bit integer, but intermediate
---     values may exceed 64 bits (for example 5 // 10 ** 30 is 0).
---
---@param operators string[]
---@param operands integer[]
---@return integer
function M.do_algebra(operators, operands)
  local pos = 1

  local function parse_power()
    local base = from_integer(operands[pos])
    if operators[pos] == "**" then
      pos = pos + 1
      return power(base, parse_power())
    end
    return base
  end

  local function parse_term()
    local left = parse_power()
    while operators[pos] == "*" or operators[pos] == "//" do
      local op = operators[pos]
      pos = pos + 1
      local right = parse_power()
      if op == "*" then
        left = multiply(left, right)
      else
        left = divide(left, right)
      end
    end
    return left
  end

  -- Every term is non-negative, and the result fits in 64 bits, so the sum
  -- of the terms modulo 2^64 is exact.
  local total = to_integer(parse_term())
  while operators[pos] do
    local op = operators[pos]
    pos = pos + 1
    local term = to_integer(parse_term())
    if op == "+" then
      total = total + term
    else
      total = total - term
    end
  end
  return total
end

return M
