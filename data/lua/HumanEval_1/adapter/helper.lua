local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i, item in ipairs(value) do
    parts[i] = show(item)
  end
  local count = 0
  for _ in pairs(value) do
    count = count + 1
  end
  if count ~= #parts then
    parts[#parts + 1] = "... (not a sequence)"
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

local function check(c, paren_string, expected)
  local result = solution.separate_paren_groups(paren_string)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
