local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, number, expected)
  local result = solution.int_to_mini_roman(number)
  if result ~= expected then
    error(string.format("case %d: int_to_mini_roman(%s) returned %s, expected %s",
      c, show(number), show(result), show(expected)))
  end
end
