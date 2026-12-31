local M = {}

--- Replaces the spaces of a string.
--
-- Every space in `text` is replaced with an underscore, except that each run
-- of more than 2 consecutive spaces is replaced as a whole with a single "-".
--
-- `text` is a UTF-8 string that may hold non-ASCII text. A character is a
-- Unicode code point, not a byte. Only the space character (U+0020) counts
-- as a space; all other characters are kept unchanged.
--
-- Examples:
--   fix_spaces("Example")      --> "Example"
--   fix_spaces("Example 1")    --> "Example_1"
--   fix_spaces(" Example 2")   --> "_Example_2"
--   fix_spaces(" Example   3") --> "_Example-3"
--
-- @param text string the input text (UTF-8)
-- @return string the text with its spaces replaced
function M.fix_spaces(text)
  -- The space byte never occurs inside a multi-byte UTF-8 sequence,
  -- so a byte pattern is safe here.
  local result = text:gsub(" +", function(run)
    if #run > 2 then
      return "-"
    end
    return string.rep("_", #run)
  end)
  return result
end

return M
