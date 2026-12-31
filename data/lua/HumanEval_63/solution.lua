local M = {}

--- The FibFib number sequence is a sequence similar to the Fibonacci sequence
--- that is defined as follows:
---   fibfib(0) == 0
---   fibfib(1) == 0
---   fibfib(2) == 1
---   fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
---
--- Efficiently computes the n-th element of the fibfib number sequence.
--- The result is guaranteed to fit in a 64-bit integer.
---
--- Examples:
---   M.fibfib(1) --> 0
---   M.fibfib(5) --> 4
---   M.fibfib(8) --> 24
---
---@param n integer index of the element (n >= 0)
---@return integer
function M.fibfib(n)
  local a, b, c = 0, 0, 1
  for _ = 1, n do
    a, b, c = b, c, a + b + c
  end
  return a
end

return M
