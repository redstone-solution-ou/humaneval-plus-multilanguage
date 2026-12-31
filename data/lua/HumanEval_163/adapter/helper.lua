local function show(value)
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = show(value[i])
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_list(result, expected)
  if type(result) ~= "table" then
    return false
  end
  local count = 0
  for _ in pairs(result) do
    count = count + 1
  end
  if count ~= #expected then
    return false
  end
  for i = 1, #expected do
    if result[i] ~= expected[i] then
      return false
    end
  end
  return true
end

local function check(c, a, b, expected)
  local result = solution.generate_integers(a, b)
  if not same_list(result, expected) then
    error(string.format("case %d: generate_integers(%d, %d) returned %s, expected %s",
      c, a, b, show(result), show(expected)))
  end
end
