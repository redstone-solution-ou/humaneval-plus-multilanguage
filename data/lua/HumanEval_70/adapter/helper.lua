local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  local n = #value
  for i = 1, n do
    parts[i] = show(value[i])
  end
  for k, v in pairs(value) do
    if not (math.type(k) == "integer" and k >= 1 and k <= n) then
      parts[#parts + 1] = "[" .. tostring(k) .. "] = " .. show(v)
    end
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_list(actual, expected)
  if type(actual) ~= "table" then
    return false
  end
  local count = 0
  for _ in pairs(actual) do
    count = count + 1
  end
  if count ~= #expected then
    return false
  end
  for i = 1, #expected do
    if math.type(actual[i]) ~= "integer" or actual[i] ~= expected[i] then
      return false
    end
  end
  return true
end

local function check(c, lst, expected)
  local input = show(lst)
  local ok, actual = pcall(solution.strange_sort_list, lst)
  if not ok then
    error(string.format("case %d: strange_sort_list(%s) raised an error: %s, expected %s",
      c, input, tostring(actual), show(expected)))
  end
  if not same_list(actual, expected) then
    error(string.format("case %d: strange_sort_list(%s) returned %s, expected %s",
      c, input, show(actual), show(expected)))
  end
end
