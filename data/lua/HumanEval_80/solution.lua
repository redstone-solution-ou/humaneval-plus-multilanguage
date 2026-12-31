local M = {}

--- Checks whether a string is happy.
-- A string is happy if its length is at least 3 characters and every 3
-- consecutive characters are distinct. The string is encoded in UTF-8, and
-- a character is a code point.
--
-- Examples:
--   M.is_happy("a")    --> false
--   M.is_happy("aa")   --> false
--   M.is_happy("abcd") --> true
--   M.is_happy("aabb") --> false
--   M.is_happy("adb")  --> true
--   M.is_happy("xyy")  --> false
--
-- @param s string the string to check
-- @return boolean true if the string is happy, false otherwise
function M.is_happy(s)
  local count = 0
  local before_previous, previous
  for _, code in utf8.codes(s) do
    if code == previous or code == before_previous then
      return false
    end
    before_previous, previous = previous, code
    count = count + 1
  end
  return count >= 3
end

return M
