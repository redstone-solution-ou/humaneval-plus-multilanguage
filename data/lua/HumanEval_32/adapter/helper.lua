-- The value of the function at x: the terms are added left to right, in doubles.
local function evaluate(xs, x)
  local sum = 0.0
  for i, coeff in ipairs(xs) do
    sum = sum + coeff * x ^ (i - 1)
  end
  return sum
end

local function check(c, xs, expected)
  -- The solution gets a copy, so that it cannot change the coefficients checked here.
  local got = solution.find_zero(table.move(xs, 1, #xs, 1, {}))
  if math.type(got) == nil then
    error(string.format("case %d: got %s, expected a zero such as %.17g", c, tostring(got), expected))
  end
  local value = evaluate(xs, got)
  local ok = math.abs(value) <= 1e-4
  if not ok and got == got and math.abs(got) ~= math.huge then
    -- A zero lies within d of the result: the values at x - d and x + d
    -- have opposite signs, or one of them is 0.
    local d = 1e-6 * math.max(1.0, math.abs(got))
    local lo, hi = evaluate(xs, got - d), evaluate(xs, got + d)
    ok = lo == 0 or hi == 0 or (lo < 0 and hi > 0) or (lo > 0 and hi < 0)
  end
  if not ok then
    error(string.format("case %d: got %.17g, where the value is %.17g, expected a zero such as %.17g",
      c, got, value, expected))
  end
end
