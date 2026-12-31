local M = {}

--- Flips the case of each character of a string: lowercase characters become
--- uppercase, and uppercase characters become lowercase.
---
--- The string is UTF-8 text, and a character is a Unicode code point, not a
--- byte. Non-ASCII letters are flipped too, with the full Unicode case
--- mappings:
---   * one character can become several ("ß" becomes "SS");
---   * "Σ" becomes "ς" at the end of a word, and "σ" elsewhere;
---   * characters that are neither lowercase nor uppercase, which includes
---     titlecase characters such as "ǅ", stay unchanged.
---
--- Examples:
---   flip_case("Hello") --> "hELLO"
---
---@param s string UTF-8 text
---@return string
function M.flip_case(s)
  error("not implemented")
end

return M
