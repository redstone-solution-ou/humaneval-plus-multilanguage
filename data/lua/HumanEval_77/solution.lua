local M = {}

--- Reports whether the integer `a` is the cube of some integer.
---
--- `a` may be negative or zero. You may assume that the input is always a
--- valid 64-bit integer.
---
--- Examples:
---
---     is_cube(1)   --> true
---     is_cube(2)   --> false
---     is_cube(-1)  --> true
---     is_cube(64)  --> true
---     is_cube(0)   --> true
---     is_cube(180) --> false
---
---@param a integer
---@return boolean
function M.is_cube(a)
  -- Convert to a float before taking the absolute value, because
  -- math.abs(math.mininteger) overflows.
  local magnitude = math.abs(a + 0.0)
  -- The root is at most 2^21, so the rounded estimate is exact for cubes.
  local root = math.floor(magnitude ^ (1 / 3) + 0.5)
  if a < 0 then
    root = -root
  end
  -- Only 2^63 can wrap around here, to a negative value that never equals a
  -- positive `a`.
  return root * root * root == a
end

return M
