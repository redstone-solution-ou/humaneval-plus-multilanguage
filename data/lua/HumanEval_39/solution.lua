local M = {}

local WITNESSES = { 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37 }

-- (a + b) % m without overflow, for 0 <= a, b < m.
local function add_mod(a, b, m)
  if a >= m - b then
    return a - (m - b)
  end
  return a + b
end

-- (a * b) % m without overflow, for 0 <= a, b < m.
local function mul_mod(a, b, m)
  local result = 0
  while b > 0 do
    if b & 1 == 1 then
      result = add_mod(result, a, m)
    end
    a = add_mod(a, a, m)
    b = b >> 1
  end
  return result
end

local function pow_mod(base, exponent, m)
  local result = 1
  base = base % m
  while exponent > 0 do
    if exponent & 1 == 1 then
      result = mul_mod(result, base, m)
    end
    base = mul_mod(base, base, m)
    exponent = exponent >> 1
  end
  return result
end

-- Miller-Rabin test, deterministic for 64-bit integers with these witnesses.
local function is_prime(k)
  if k < 2 then
    return false
  end
  for _, p in ipairs(WITNESSES) do
    if k % p == 0 then
      return k == p
    end
  end

  local d, s = k - 1, 0
  while d & 1 == 0 do
    d = d >> 1
    s = s + 1
  end

  for _, a in ipairs(WITNESSES) do
    local x = pow_mod(a, d, k)
    if x ~= 1 and x ~= k - 1 then
      local composite = true
      for _ = 1, s - 1 do
        x = mul_mod(x, x, k)
        if x == k - 1 then
          composite = false
          break
        end
      end
      if composite then
        return false
      end
    end
  end
  return true
end

--- Returns the n-th number that is a Fibonacci number and is also prime.
---
--- Examples:
---   prime_fib(1) --> 2
---   prime_fib(2) --> 3
---   prime_fib(3) --> 5
---   prime_fib(4) --> 13
---   prime_fib(5) --> 89
---
---@param n integer 1-based position in the sequence of prime Fibonacci numbers
---@return integer
function M.prime_fib(n)
  local a, b = 1, 2
  local count = 0
  while true do
    if is_prime(b) then
      count = count + 1
      if count == n then
        return b
      end
    end
    a, b = b, a + b
  end
end

return M
