local M = {}

--- Out of a list of strings, return the longest one.
-- Return the first one in case of multiple strings of the same length.
-- Return nil in case the input list is empty.
--
-- The strings are encoded in UTF-8. The length of a string is its number of
-- characters, where a character is a Unicode code point, not a byte.
--
-- Examples:
--   M.longest({})                    --> nil
--   M.longest({"a", "b", "c"})       --> "a"
--   M.longest({"a", "bb", "ccc"})    --> "ccc"
--
-- @param strings string[] a sequence of valid UTF-8 strings
-- @return string|nil the longest string, or nil if the list is empty
function M.longest(strings)
  error("not implemented")
end

return M
