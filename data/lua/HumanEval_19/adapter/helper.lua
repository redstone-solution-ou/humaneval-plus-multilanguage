local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, numbers, expected)
  local result = solution.sort_numbers(numbers)
  if result ~= expected then
    error(string.format("case %d: sort_numbers(%s) returned %s, expected %s",
      c, show(numbers), show(result), show(expected)))
  end
end
