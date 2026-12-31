local function show(v)
  if type(v) == "string" then
    return string.format("%q", v)
  end
  return tostring(v)
end

local function check(c, s, expected)
  local result = solution.decode_shift(s)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)), 0)
  end
end
