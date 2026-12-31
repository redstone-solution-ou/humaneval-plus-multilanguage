local function show(values, count)
  local parts = {}
  for i = 1, count do
    local v = values[i]
    parts[i] = type(v) == "string" and string.format("%q", v) or tostring(v)
  end
  return "(" .. table.concat(parts, ", ") .. ")"
end

-- The solution returns multiple values; expected is the sequence of them.
local function check(c, n, expected)
  local result = table.pack(solution.even_odd_palindrome(n))
  local ok = result.n == #expected
  for i = 1, #expected do
    ok = ok and result[i] == expected[i]
  end
  if not ok then
    error(string.format("case %d: got %s, expected %s", c,
      show(result, result.n), show(expected, #expected)))
  end
end
