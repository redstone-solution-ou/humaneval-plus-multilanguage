local M = {}

-- The highest day of each month (29 is always accepted for February).
local MAX_DAYS = { 31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 }

--- Validates a date string.
--
-- The date is valid if all of the following rules are satisfied:
--
-- 1. The date string is not empty.
-- 2. The number of days is not less than 1 or higher than 31 for months
--    1, 3, 5, 7, 8, 10, 12. It is not less than 1 or higher than 30 for
--    months 4, 6, 9, 11. It is not less than 1 or higher than 29 for month 2.
-- 3. The month is not less than 1 or higher than 12.
-- 4. The date is in the format mm-dd-yyyy.
--
-- Examples:
--
--     M.valid_date("03-11-2000") --> true
--     M.valid_date("15-01-2012") --> false
--     M.valid_date("04-0-2040")  --> false
--     M.valid_date("06-04-2020") --> true
--     M.valid_date("06/04/2020") --> false
--
---@param date string the date string to validate
---@return boolean valid true if the date is valid, false otherwise
function M.valid_date(date)
  local month, day = date:match("^(%d%d)%-(%d%d)%-%d%d%d%d$")
  if not month then
    return false
  end
  local max_day = MAX_DAYS[math.tointeger(tonumber(month))]
  if not max_day then
    return false
  end
  local d = tonumber(day)
  return d >= 1 and d <= max_day
end

return M
