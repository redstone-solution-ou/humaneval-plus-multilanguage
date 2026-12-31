local M = {}

local SHIFT = 2 * 2
local BYTE_A = string.byte("a")

local function rotate(letter)
  return string.char((letter:byte() - BYTE_A + SHIFT) % 26 + BYTE_A)
end

--- Encrypts a string by rotating the alphabet.
--
-- Each lowercase letter `a`-`z` is shifted down the alphabet by two multiplied
-- by two places (4 places), wrapping around from `z` to `a`. All other
-- characters are left unchanged.
--
-- Examples:
--
--     M.encrypt("hi")        --> "lm"
--     M.encrypt("asdfghjkl") --> "ewhjklnop"
--     M.encrypt("gf")        --> "kj"
--     M.encrypt("et")        --> "ix"
--
---@param s string the text to encrypt
---@return string encrypted the encrypted text
function M.encrypt(s)
  local encrypted = s:gsub("[a-z]", rotate)
  return encrypted
end

return M
