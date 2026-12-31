local M = {}

local MASK = 0xffffffff

-- Rotation amounts: one row for each round, repeated every 4 steps.
local SHIFTS = {
  { 7, 12, 17, 22 },
  { 5, 9, 14, 20 },
  { 4, 11, 16, 23 },
  { 6, 10, 15, 21 },
}

-- Constants derived from the sine function, for steps 0 to 63.
local K = {}
for i = 0, 63 do
  K[i] = math.floor(math.abs(math.sin(i + 1)) * 2.0 ^ 32)
end

local BLOCK_FORMAT = "<" .. string.rep("I4", 16)

local function rotate_left(x, n)
  return ((x << n) | (x >> (32 - n))) & MASK
end

--- Returns the MD5 hash of the string `text` (of its bytes), as a string of
--- 32 lowercase hexadecimal digits.
--- If `text` is an empty string, returns nil.
---
--- Example:
---   M.string_to_md5("Hello world") == "3e25960a79dbc69b674cd4ec67a72c62"
---
---@param text string
---@return string|nil
function M.string_to_md5(text)
  if text == "" then
    return nil
  end

  local message = text
    .. "\x80"
    .. string.rep("\0", (55 - #text) % 64)
    .. string.pack("<I8", #text * 8)

  local a0, b0, c0, d0 = 0x67452301, 0xefcdab89, 0x98badcfe, 0x10325476

  for offset = 1, #message, 64 do
    local words = { string.unpack(BLOCK_FORMAT, message, offset) }
    local a, b, c, d = a0, b0, c0, d0

    for i = 0, 63 do
      local round = i // 16
      local f, g
      if round == 0 then
        f = (b & c) | (~b & d)
        g = i
      elseif round == 1 then
        f = (d & b) | (~d & c)
        g = (5 * i + 1) % 16
      elseif round == 2 then
        f = b ~ c ~ d
        g = (3 * i + 5) % 16
      else
        f = c ~ (b | (~d & MASK))
        g = (7 * i) % 16
      end

      local sum = (a + f + K[i] + words[g + 1]) & MASK
      local shift = SHIFTS[round + 1][i % 4 + 1]
      a, d, c, b = d, c, b, (b + rotate_left(sum, shift)) & MASK
    end

    a0 = (a0 + a) & MASK
    b0 = (b0 + b) & MASK
    c0 = (c0 + c) & MASK
    d0 = (d0 + d) & MASK
  end

  local digest = string.pack("<I4I4I4I4", a0, b0, c0, d0)
  return (digest:gsub(".", function(char)
    return string.format("%02x", char:byte())
  end))
end

return M
