local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local items = {}
  for k, v in pairs(value) do
    items[#items + 1] = "[" .. show(k) .. "] = " .. show(v)
  end
  table.sort(items)
  return "{" .. table.concat(items, ", ") .. "}"
end

local function same_dict(result, expected)
  if type(result) ~= "table" then
    return false
  end
  for k, v in pairs(expected) do
    if result[k] ~= v then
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

local function check(c, text, expected)
  local result = solution.histogram(text)
  if not same_dict(result, expected) then
    error(string.format("case %d: histogram(%s) returned %s, expected %s",
      c, show(text), show(result), show(expected)))
  end
end
