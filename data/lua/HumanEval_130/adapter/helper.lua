local function format_value(value)
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = tostring(value[i])
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function close(result, expected)
  return type(result) == "number"
    and math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function matches(result, expected)
  if type(result) ~= "table" or #result ~= #expected then
    return false
  end
  for i = 1, #expected do
    if not close(result[i], expected[i]) then
      return false
    end
  end
  return true
end

local function check(c, n, expected)
  local result = solution.tri(n)
  if not matches(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, format_value(result), format_value(expected)))
  end
end
