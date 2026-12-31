local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  local length = #value
  for i = 1, length do
    parts[i] = show(value[i])
  end
  for k, v in pairs(value) do
    if not (math.type(k) == "integer" and k >= 1 and k <= length) then
      parts[#parts + 1] = "[" .. show(k) .. "] = " .. show(v)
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

local function check(c, lst, expected)
  local result = solution.odd_count(lst)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
