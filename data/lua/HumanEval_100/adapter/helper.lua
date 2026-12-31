local function show(value)
  if type(value) ~= "table" then
    if type(value) == "string" then
      return string.format("%q", value)
    end
    return tostring(value)
  end
  local parts = {}
  local length = #value
  for i = 1, length do
    parts[i] = show(value[i])
  end
  for k, v in pairs(value) do
    if not (math.type(k) == "integer" and k >= 1 and k <= length) then
      parts[#parts + 1] = "[" .. tostring(k) .. "] = " .. show(v)
    end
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

local function check(c, n, expected)
  local result = solution.make_a_pile(n)
  if not same_list(result, expected) then
    error(string.format("case %d: make_a_pile(%s) returned %s, expected %s",
      c, show(n), show(result), show(expected)))
  end
end
