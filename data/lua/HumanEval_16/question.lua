local M = {}

--- Counts the distinct characters of a string, regardless of case.
--
-- The string is encoded in UTF-8. A character is a Unicode code point, not a
-- byte. Case is ignored for all Unicode letters, not only for ASCII: the
-- result is the number of distinct code points in the lowercase form of the
-- string, by the full, locale-independent Unicode lowercase mapping. In this
-- mapping:
--   * "É" and "é" are the same character, and so are "Д" and "д";
--   * "İ" (U+0130) becomes two code points, "i" and U+0307;
--   * "Σ" becomes "ς" at the end of a word (the Final_Sigma rule of Unicode)
--     and "σ" elsewhere; "ς" and "σ" are distinct characters.
-- Accents are significant ("e" and "é" differ), and no normalization is done.
--
-- Examples:
--   M.count_distinct_characters("xyzXYZ") --> 3
--   M.count_distinct_characters("Jerry")  --> 4
--
-- @param s string: a valid UTF-8 string
-- @return integer: the number of distinct characters
function M.count_distinct_characters(s)
  error("not implemented")
end

return M
