local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, text, expected)
  local result = solution.remove_vowels(text)
  if result ~= expected then
    error(string.format("case %d: remove_vowels(%s) returned %s, expected %s",
      c, show(text), show(result), show(expected)))
  end
end
