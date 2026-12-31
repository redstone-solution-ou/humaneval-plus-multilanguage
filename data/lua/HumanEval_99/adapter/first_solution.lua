local M = {}

--- Takes a string that represents a number and returns the closest integer
--- to it. If the number is equidistant from two integers, it is rounded away
--- from zero.
---
--- Examples:
---
---     closest_integer("10")   --> 10
---     closest_integer("15.3") --> 15
---
--- Note:
--- Rounding away from zero means that if the given number is equidistant
--- from two integers, the one to return is the one that is the farthest from
--- zero. For example, closest_integer("14.5") returns 15 and
--- closest_integer("-14.5") returns -15.
---
--- The string is read as a double-precision float, and the result is of the
--- integer subtype (it always fits in 64 bits).
---
---@param value string
---@return integer
function M.closest_integer(value)
  -- Adding 0.0 converts an integer to a float.
  local number = tonumber(value) + 0.0
  -- math.modf is exact, unlike math.floor(number + 0.5).
  local whole, fraction = math.modf(number)
  if fraction >= 0.5 then
    whole = whole + 1
  elseif fraction <= -0.5 then
    whole = whole - 1
  end
  return math.tointeger(whole)
end

return M
