local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, x, shift, expected)
  local result = solution.circular_shift(x, shift)
  if result ~= expected then
    error(string.format("case %d: circular_shift(%d, %d) returned %s, expected %s",
      c, x, shift, show(result), show(expected)))
  end
end
