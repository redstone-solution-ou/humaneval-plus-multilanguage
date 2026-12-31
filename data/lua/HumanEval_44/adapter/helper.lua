local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, x, base, expected)
  local result = solution.change_base(x, base)
  if result ~= expected then
    error(string.format("case %d: change_base(%d, %d) returned %s, expected %s",
      c, x, base, show(result), show(expected)))
  end
end
