local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = show_item and show_item(value[i]) or
      (type(value[i]) == "string" and string.format("%q", value[i]) or tostring(value[i]))
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_list(a, b)
  if type(a) ~= "table" or #a ~= #b then
    return false
  end
  for i = 1, #b do
    if a[i] ~= b[i] then
      return false
    end
  end
  return true
end

local function check(c, s, expected)
  local result = solution.words_string(s)
  if not same_list(result, expected) then
    error(string.format("case %d: words_string(%s) = %s, expected %s",
      c, show(s), show(result), show(expected)))
  end
end
