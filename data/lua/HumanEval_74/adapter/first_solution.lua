local M = {}

-- Returns the total number of code points in the strings of the list.
local function total_chars(lst)
  local total = 0
  for _, s in ipairs(lst) do
    total = total + utf8.len(s)
  end
  return total
end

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
  if total_chars(lst1) <= total_chars(lst2) then
    return lst1
  end
  return lst2
end

return M
