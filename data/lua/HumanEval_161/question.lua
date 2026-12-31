local M = {}

--- Swaps the case of every letter of a string, or reverses the string.
--
-- Each letter of `s` changes from lowercase to uppercase or vice versa, and
-- every other character stays as it is. If `s` contains no letters, the
-- result is `s` with its characters in reverse order.
--
-- `s` is a UTF-8 string that may contain non-ASCII text. A character is a
-- Unicode code point, not a byte or a UTF-16 unit. Letters are the Unicode
-- letters (general categories Lu, Ll, Lt, Lm and Lo), not only the ASCII ones:
--   * each letter is converted on its own, with the full Unicode case mapping,
--     so one letter can become several characters ("ß" becomes "SS");
--   * a letter that has no other case (for example "日") stays as it is, but
--     it still counts as a letter, so the string is not reversed.
--
-- Examples:
--   M.solve("1234") --> "4321"
--   M.solve("ab")   --> "AB"
--   M.solve("#a@C") --> "#A@c"
--
-- @param s string the UTF-8 input string
-- @return string the resulting UTF-8 string
function M.solve(s)
  error("not implemented")
end

return M
