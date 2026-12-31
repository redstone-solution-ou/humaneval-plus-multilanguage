local M = {}

-- Converts a number, or a string with "." or "," as decimal separator, to a number.
local function to_number(value)
  if type(value) == "string" then
    -- The parentheses drop the second result of gsub.
    return tonumber((value:gsub(",", ".")))
  end
  return value
end

--- Takes two values, each an integer, a float, or a string representing a real
--- number, and returns the larger one in its given type.
--- Returns nil if the values are equal.
--- Note: if a real number is represented as a string, the decimal separator
--- might be "." or ",".
---
--- Examples:
---   M.compare_one(1, 2.5)     --> 2.5
---   M.compare_one(1, "2,3")   --> "2,3"
---   M.compare_one("5,1", "6") --> "6"
---   M.compare_one("1", 1)     --> nil
---
---@param a integer|number|string
---@param b integer|number|string
---@return integer|number|string|nil
function M.compare_one(a, b)
  local x, y = to_number(a), to_number(b)
  if x == y then
    return nil
  end
  if x > y then
    return a
  end
  return b
end

return M
