local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, s, expected)
  local result = solution.encrypt(s)
  if result ~= expected then
    error(string.format("case %d: encrypt(%s) returned %s, expected %s",
      c, show(s), show(result), show(expected)))
  end
end
