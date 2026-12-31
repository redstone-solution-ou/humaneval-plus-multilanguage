local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, n, expected)
  local result = solution.string_sequence(n)
  if result ~= expected then
    error(string.format("case %d: string_sequence(%s) returned %s, expected %s",
      c, show(n), show(result), show(expected)))
  end
end
