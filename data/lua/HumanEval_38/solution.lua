local M = {}

--- Splits a UTF-8 string into a list of its characters.
---@param s string
---@return string[]
local function characters(s)
  local chars = {}
  for ch in s:gmatch(utf8.charpattern) do
    chars[#chars + 1] = ch
  end
  return chars
end

--- Returns the string encoded by cycling groups of three characters.
---@param s string
---@return string
function M.encode_cyclic(s)
  local chars = characters(s)
  -- Cycle the characters in each group of 3. A shorter last group is unchanged.
  for i = 1, #chars - 2, 3 do
    chars[i], chars[i + 1], chars[i + 2] = chars[i + 1], chars[i + 2], chars[i]
  end
  return table.concat(chars)
end

--- Takes as input a string encoded with the `encode_cyclic` function.
--- Returns the decoded string.
---@param s string
---@return string
function M.decode_cyclic(s)
  local chars = characters(s)
  for i = 1, #chars - 2, 3 do
    chars[i], chars[i + 1], chars[i + 2] = chars[i + 2], chars[i], chars[i + 1]
  end
  return table.concat(chars)
end

return M
