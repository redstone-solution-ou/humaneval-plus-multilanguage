local M = {}

--- Given the lengths of the three sides of a triangle, returns true if the
--- three sides form a right-angled triangle, false otherwise.
--- A right-angled triangle is a triangle in which one angle is a right angle,
--- or 90 degrees. The sides can be given in any order, and the comparison is
--- exact (no tolerance).
---
--- Example:
---   M.right_angle_triangle(3, 4, 5) --> true
---   M.right_angle_triangle(1, 2, 3) --> false
---
---@param a number
---@param b number
---@param c number
---@return boolean
function M.right_angle_triangle(a, b, c)
  local a2, b2, c2 = a * a, b * b, c * c
  return a2 == b2 + c2 or b2 == a2 + c2 or c2 == a2 + b2
end

return M
