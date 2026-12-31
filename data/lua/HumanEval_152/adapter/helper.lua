local function show(value)
  if type(value) ~= "table" then
    if type(value) == "string" then
      return string.format("%q", value)
    end
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = tostring(value[i])
  end
  for k, v in pairs(value) do
    if math.type(k) ~= "integer" or k < 1 or k > #value then
      parts[#parts + 1] = "[" .. tostring(k) .. "] = " .. tostring(v)
    end
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_list(result, expected)
  if type(result) ~= "table" then
    return false
  end
  for i = 1, #expected do
    if result[i] ~= expected[i] then
      return false
    end
  end
  for k in pairs(result) do
    if expected[k] == nil then
      return false
    end
  end
  return true
end

local function check(c, game, guess, expected)
  local result = solution.compare(game, guess)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
