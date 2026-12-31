local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, s, expected)
  local result = solution.decode_cyclic(s)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)), 0)
  end
end
