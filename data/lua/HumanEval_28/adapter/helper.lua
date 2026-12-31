local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return string.format("%s (%s)", tostring(value), type(value))
end

local function check(c, strings, expected)
  local result = solution.concatenate(strings)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
