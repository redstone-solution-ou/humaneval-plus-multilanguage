local M = {}

local VALID_EXTENSIONS = { txt = true, exe = true, dll = true }
local MAX_DIGITS = 3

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
  -- The dot, the digits and the extensions are ASCII, and ASCII bytes never
  -- occur inside a multi-byte UTF-8 sequence, so byte patterns are safe.
  -- The first letter is one of 'a'-'z' and 'A'-'Z' only: an accented letter
  -- (as "é") is not one of them.
  local extension = file_name:match("^[A-Za-z][^.]*%.([^.]*)$")
  if not extension or not VALID_EXTENSIONS[extension] then
    return "No"
  end

  local _, digits = file_name:gsub("[0-9]", "")
  if digits > MAX_DIGITS then
    return "No"
  end

  return "Yes"
end

return M
