local function format_value(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = format_value(value[i])
  end
  -- Also show the keys that are not part of the sequence.
  for k, v in pairs(value) do
    if not (math.type(k) == "integer" and k >= 1 and k <= #value) then
      parts[#parts + 1] = "[" .. tostring(k) .. "] = " .. format_value(v)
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

local function check(c, music_string, expected)
  local result = solution.parse_music(music_string)
  if not same_list(result, expected) then
    error(string.format("case %d: parse_music(%s) returned %s, expected %s",
      c, format_value(music_string), format_value(result), format_value(expected)))
  end
end
