local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  local count = 0
  for i, item in ipairs(value) do
    parts[i] = show(item)
    count = i
  end
  for k, item in pairs(value) do
    if not (math.type(k) == "integer" and k >= 1 and k <= count) then
      parts[#parts + 1] = "[" .. show(k) .. "] = " .. show(item)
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
    if result[i] ~= expected[i] then
      return false
    end
  end
  return true
end

local function check(c, arr, expected)
  local result = solution.by_length(arr)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
