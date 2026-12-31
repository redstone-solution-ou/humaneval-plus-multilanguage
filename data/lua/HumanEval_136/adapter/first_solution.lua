local M = {}

--- Finds the largest negative integer and the smallest positive integer
--- in a list.
---
--- Returns two values, `a` and `b`, where `a` is the largest of the negative
--- integers and `b` is the smallest of the positive integers in the list.
--- If there are no negative or no positive integers, the corresponding value
--- is nil.
---
--- Examples:
---   largest_smallest_integers({2, 4, 1, 3, 5, 7}) --> nil, 1
---   largest_smallest_integers({})                 --> nil, nil
---   largest_smallest_integers({0})                --> nil, nil
---
---@param lst integer[]
---@return integer|nil a the largest negative integer, or nil
---@return integer|nil b the smallest positive integer, or nil
function M.largest_smallest_integers(lst)
  local a, b
  for _, x in ipairs(lst) do
    if x < 0 then
      if a == nil or x > a then
        a = x
      end
    elseif x > 0 then
      if b == nil or x < b then
        b = x
      end
    end
  end
  return a, b
end

return M
