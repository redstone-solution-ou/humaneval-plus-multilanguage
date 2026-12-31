local function show(value)
  if type(value) == "string" then
    return '"' .. value .. '"'
  end
  return tostring(value)
end

local function check(c, strings, expected)
  local result = solution.longest(strings)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
