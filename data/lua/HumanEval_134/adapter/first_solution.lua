local M = {}

--- Checks whether the last character of a string is a letter that stands alone.
--
-- Returns true if the last character of `txt` is an alphabetical character
-- (an ASCII letter, A-Z or a-z) and is not a part of a word, and false
-- otherwise.
--
-- Note: a "word" is a group of characters separated by spaces (" ").
--
-- Examples:
--   M.check_if_last_char_is_a_letter("apple pie")    --> false
--   M.check_if_last_char_is_a_letter("apple pi e")   --> true
--   M.check_if_last_char_is_a_letter("apple pi e ")  --> false
--   M.check_if_last_char_is_a_letter("")             --> false
--
---@param txt string
---@return boolean
function M.check_if_last_char_is_a_letter(txt)
  -- The leading space lets one pattern also cover a string of a single letter.
  return (" " .. txt):find(" [A-Za-z]$") ~= nil
end

return M
