local M = {}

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
  error("not implemented")
end

return M
