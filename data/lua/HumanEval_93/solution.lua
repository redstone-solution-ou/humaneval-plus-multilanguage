local M = {}

-- Each vowel, mapped to the letter 2 places ahead of it.
local VOWEL_REPLACEMENTS = {
  a = "c", e = "g", i = "k", o = "q", u = "w",
  A = "C", E = "G", I = "K", O = "Q", U = "W",
}

local function encode_letter(letter)
  local swapped = letter:lower()
  if swapped == letter then
    swapped = letter:upper()
  end
  return VOWEL_REPLACEMENTS[swapped] or swapped
end

--- Encodes a message: swaps the case of all letters, then replaces each vowel
--- with the letter that appears 2 places ahead of that vowel in the English
--- alphabet.
--- Assume only letters (and spaces, as in the second example).
---
--- Examples:
---   M.encode("test")              --> "TGST"
---   M.encode("This is a message") --> "tHKS KS C MGSSCGG"
---
---@param message string
---@return string
function M.encode(message)
  -- The parentheses drop the second result of gsub (the match count).
  return (message:gsub("%a", encode_letter))
end

return M
