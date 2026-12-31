local function show(value)
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = tostring(value[i])
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_list(a, b)
  if type(a) ~= "table" then
    return false
  end
  local count = 0
  for _ in pairs(a) do
    count = count + 1
  end
  if count ~= #b then
    return false
  end
  for i = 1, #b do
    if a[i] ~= b[i] then
      return false
    end
  end
  return true
end

local function check(c, x, expected)
  local result = solution.unique_digits(x)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
