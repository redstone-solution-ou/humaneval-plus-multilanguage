local M = {}

--- Returns the list whose strings have the smaller total number of characters.
--
-- If the two lists have the same total number of characters, returns the
-- first list.
--
-- The strings are encoded in UTF-8. A character is a Unicode code point, not
-- a byte or a UTF-16 unit: "é" counts as one character.
--
-- Examples:
--   M.total_match({}, {})                                              --> {}
--   M.total_match({"hi", "admin"}, {"hI", "Hi"})                       --> {"hI", "Hi"}
--   M.total_match({"hi", "admin"}, {"hi", "hi", "admin", "project"})   --> {"hi", "admin"}
--   M.total_match({"hi", "admin"}, {"hI", "hi", "hi"})                 --> {"hI", "hi", "hi"}
--   M.total_match({"4"}, {"1", "2", "3", "4", "5"})                    --> {"4"}
--
-- @param lst1 string[] the first list of strings
-- @param lst2 string[] the second list of strings
-- @return string[] the list with fewer characters in total
function M.total_match(lst1, lst2)
  error("not implemented")
end

return M
