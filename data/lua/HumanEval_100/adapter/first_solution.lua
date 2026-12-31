local M = {}

--- Given a positive integer n, you have to make a pile of n levels of stones.
--- The first level has n stones.
--- The number of stones in the next level is:
---   - the next odd number if n is odd.
---   - the next even number if n is even.
--- Return the number of stones in each level in a sequence, where the element
--- at index i is the number of stones in level i (indices start at 1).
---
--- Examples:
--- > make_a_pile(3)
--- {3, 5, 7}
---
---@param n integer
---@return integer[]
function M.make_a_pile(n)
  local pile = {}
  for i = 1, n do
    pile[i] = n + 2 * (i - 1)
  end
  return pile
end

return M
