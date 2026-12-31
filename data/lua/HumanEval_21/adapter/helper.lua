local function format_value(value)
  if type(value) ~= "table" then
    if type(value) == "string" then
      return string.format("%q", value)
    end
    return tostring(value)
  end
  local parts = {}
  for i, item in ipairs(value) do
    parts[i] = format_value(item)
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function is_close(result, expected)
  if type(result) ~= "number" then
    return false
  end
  return result == expected
    or math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function lists_close(result, expected)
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
    if not is_close(result[i], expected[i]) then
      return false
    end
  end
  return true
end

local function check(c, numbers, expected)
  local result = solution.rescale_to_unit(numbers)
  if not lists_close(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, format_value(result), format_value(expected)))
  end
end
