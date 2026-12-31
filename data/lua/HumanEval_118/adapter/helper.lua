local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, word, expected)
  local result = solution.get_closest_vowel(word)
  if result ~= expected then
    error(string.format("case %d: get_closest_vowel(%s) returned %s, expected %s",
      c, show(word), show(result), show(expected)))
  end
end
