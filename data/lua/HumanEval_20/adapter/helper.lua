local function close(result, expected)
  if type(result) ~= "number" then
    return false
  end
  return result == expected
    or math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function show(values, n)
  local parts = {}
  for i = 1, n do
    local v = values[i]
    if math.type(v) == "float" then
      parts[i] = string.format("%.17g", v)
    else
      parts[i] = tostring(v)
    end
  end
  return "(" .. table.concat(parts, ", ") .. ")"
end

local function check(c, numbers, expected)
  local result = table.pack(solution.find_closest_elements(numbers))
  local ok = result.n == #expected
  for i = 1, #expected do
    ok = ok and close(result[i], expected[i])
  end
  if not ok then
    error(string.format("case %d: got %s, expected %s", c,
      show(result, result.n), show(expected, #expected)))
  end
end
