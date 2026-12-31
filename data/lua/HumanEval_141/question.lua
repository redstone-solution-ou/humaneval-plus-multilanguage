local M = {}

--- Checks whether a string is a valid file name.
--
-- A file name is valid if and only if all the following conditions are met:
--
-- - It contains no more than three digits ('0'-'9').
-- - It contains exactly one dot '.'.
-- - The substring before the dot is not empty, and it starts with a letter
--   of the Latin alphabet ('a'-'z' or 'A'-'Z').
-- - The substring after the dot is one of "txt", "exe" or "dll".
--
-- The file name is a UTF-8 string and may contain non-ASCII text. A character
-- is a Unicode code point, not a byte.
--
-- Examples:
--
--     M.file_name_check("example.txt")  --> "Yes"
--     M.file_name_check("1example.dll") --> "No" (the name should start with a Latin letter)
--
---@param file_name string the file name, encoded in UTF-8
---@return string # "Yes" if the file name is valid, "No" otherwise
function M.file_name_check(file_name)
  error("not implemented")
end

return M
