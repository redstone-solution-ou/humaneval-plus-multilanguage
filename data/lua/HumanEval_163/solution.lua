local M = {}

--- Given two positive integers a and b, return the even digits between a
--- and b (both inclusive), in ascending order.
---
--- For example:
---   generate_integers(2, 8)   --> {2, 4, 6, 8}
---   generate_integers(8, 2)   --> {2, 4, 6, 8}
---   generate_integers(10, 14) --> {}
---
---@param a integer
---@param b integer
---@return integer[]
function M.generate_integers(a, b)
  local low, high = math.min(a, b), math.max(a, b)
  local result = {}
  for digit = 2, 8, 2 do
    if low <= digit and digit <= high then
      result[#result + 1] = digit
    end
  end
  return result
end

return M
