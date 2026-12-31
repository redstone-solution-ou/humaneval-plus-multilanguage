local M = {}

--- Return the length of the given string, in characters.
--
-- The string is encoded in UTF-8. A character is a Unicode code point,
-- not a byte: "é" (U+00E9) has length 1, although it takes 2 bytes.
--
-- Examples:
--
--     M.strlen("")    --> 0
--     M.strlen("abc") --> 3
--
-- @param s string: the text, encoded in UTF-8
-- @return integer: the number of code points in s
function M.strlen(s)
  return (assert(utf8.len(s, 1, -1, true)))
end

return M
