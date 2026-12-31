local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local items = {}
  for i = 1, #value do
    items[i] = show(value[i])
  end
  return "{" .. table.concat(items, ", ") .. "}"
end

local function same_list(result, expected)
  if type(result) ~= "table" or #result ~= #expected then
    return false
  end
  for i = 1, #expected do
    if result[i] ~= expected[i] then
      return false
    end
  end
  return true
end

local function check(c, n, expected)
  local result = solution.factorize(n)
  if not same_list(result, expected) then
    error(string.format("case %d: factorize(%s) returned %s, expected %s",
      c, show(n), show(result), show(expected)))
  end
end
