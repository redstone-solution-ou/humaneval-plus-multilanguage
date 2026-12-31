local function show(value)
  if type(value) ~= "table" then
    if type(value) == "string" then
      return string.format("%q", value)
    end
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
    if math.type(result[i]) ~= "integer" or result[i] ~= expected[i] then
      return false
    end
  end
  return true
end

local function check(c, number, need, remaining, expected)
  local result = solution.eat(number, need, remaining)
  if not same_list(result, expected) then
    error(string.format("case %d: eat(%d, %d, %d) returned %s, expected %s",
      c, number, need, remaining, show(result), show(expected)))
  end
end
