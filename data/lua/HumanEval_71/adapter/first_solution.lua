local M = {}

--- Given the lengths of the three sides of a triangle, return the area of the
--- triangle rounded to 2 decimal places if the three sides form a valid
--- triangle. Otherwise return -1.
---
--- Three sides make a valid triangle when the sum of any two sides is greater
--- than the third side.
---
--- Examples:
---   triangle_area(3, 4, 5) == 6.00
---   triangle_area(1, 2, 10) == -1
---
---@param a number
---@param b number
---@param c number
---@return number
function M.triangle_area(a, b, c)
  if a + b <= c or a + c <= b or b + c <= a then
    return -1
  end
  -- Heron's formula
  local s = (a + b + c) / 2
  local area = math.sqrt(s * (s - a) * (s - b) * (s - c))
  -- string.format rounds the exact value of the double correctly
  return tonumber(string.format("%.2f", area))
end

return M
