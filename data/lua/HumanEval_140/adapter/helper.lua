local function show(value)
  if type(value) == "string" then
    return '"' .. value .. '"'
  end
  return tostring(value)
end

local function check(c, text, expected)
  local result = solution.fix_spaces(text)
  if result ~= expected then
    error(string.format("case %d: fix_spaces(%s) returned %s, expected %s",
      c, show(text), show(result), show(expected)))
  end
end
