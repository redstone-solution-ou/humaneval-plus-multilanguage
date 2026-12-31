local M = {}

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
  error("not implemented")
end

return M
