local function show(value)
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = tostring(value[i])
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_floats(result, expected)
  if type(result) ~= "table" then
    return false
  end
  local count = 0
  for _ in pairs(result) do
    count = count + 1
  end
  if count ~= #expected then
    return false
  end
  for i = 1, #expected do
    local r, e = result[i], expected[i]
    if type(r) ~= "number" then
      return false
    end
    if not (math.abs(r - e) <= 1e-06 + 1e-7 * math.abs(e)) then
      return false
    end
  end
  return true
end

local function check(c, coeffs, expected)
  local result = solution.derivative(coeffs)
  if not same_floats(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
