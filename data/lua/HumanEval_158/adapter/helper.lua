local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, words, expected)
  local result = solution.find_max(words)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
