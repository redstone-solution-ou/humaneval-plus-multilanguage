local M = {}

--- Finds the most repeated letters of a string of space-separated letters.
---
--- Returns a table that maps each letter with the highest number of
--- occurrences to that number. If several letters share the highest count,
--- all of them are in the table. If the string has no letters, the table is
--- empty.
---
--- The string is UTF-8 text and can have non-ASCII letters. A letter is one
--- Unicode code point, not one byte. Each key of the result is the UTF-8
--- string of one letter.
---
--- Examples:
---   M.histogram("a b c")     --> { a = 1, b = 1, c = 1 }
---   M.histogram("a b b a")   --> { a = 2, b = 2 }
---   M.histogram("a b c a b") --> { a = 2, b = 2 }
---   M.histogram("b b b b a") --> { b = 4 }
---   M.histogram("")          --> {}
---
---@param text string space-separated letters
---@return table<string, integer> counts the most repeated letters and their count
function M.histogram(text)
  error("not implemented")
end

return M
