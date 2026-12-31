local M = {}

--- Returns true if the object `q` will fly, and false otherwise.
--
-- The object `q` will fly if it is balanced (it is a palindromic list) and the
-- sum of its elements is less than or equal to the maximum possible weight `w`.
--
-- Examples:
--
--     will_it_fly({1, 2}, 5) --> false
--     -- 1+2 is less than the maximum possible weight, but it's unbalanced.
--
--     will_it_fly({3, 2, 3}, 1) --> false
--     -- it's balanced, but 3+2+3 is more than the maximum possible weight.
--
--     will_it_fly({3, 2, 3}, 9) --> true
--     -- 3+2+3 is less than the maximum possible weight, and it's balanced.
--
--     will_it_fly({3}, 5) --> true
--     -- 3 is less than the maximum possible weight, and it's balanced.
--
---@param q number[]
---@param w number
---@return boolean
function M.will_it_fly(q, w)
  local n = #q
  for i = 1, n // 2 do
    if q[i] ~= q[n - i + 1] then
      return false
    end
  end

  local sum = 0
  for _, x in ipairs(q) do
    sum = sum + x
  end
  return sum <= w
end

return M
