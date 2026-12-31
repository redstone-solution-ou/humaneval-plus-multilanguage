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
--- The result is of the integer subtype (it always fits in 64 bits).
---
---@param value string
---@return integer
function M.closest_integer(value)
  local text = value:match("^%s*(.-)%s*$")
  local sign, digits, fraction = text:match("^([+-]?)(%d*)%.?(%d*)$")
  if sign and (#digits > 0 or #fraction > 0) then
    -- Exact decimal arithmetic: a double cannot hold every 64-bit integer.
    -- The magnitude is accumulated as a negative number, which has the
    -- larger range.
    local whole = 0
    for i = 1, #digits do
      whole = whole * 10 - (digits:byte(i) - 48)
    end
    if #fraction > 0 and fraction:byte(1) >= 53 then
      whole = whole - 1
    end
    if sign ~= "-" then
      whole = -whole
    end
    return whole
  end
  -- Other notations (an exponent, hexadecimal): through a float.
  local number = tonumber(text) + 0.0
  local whole, part = math.modf(number)
  if part >= 0.5 then
    whole = whole + 1
  elseif part <= -0.5 then
    whole = whole - 1
  end
  return math.tointeger(whole)
end

return M
