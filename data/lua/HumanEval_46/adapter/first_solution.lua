local M = {}

--- Computes the n-th element of the fib4 number sequence.
---
--- The fib4 sequence is similar to the Fibonacci sequence and is defined as follows:
---   fib4(0) -> 0
---   fib4(1) -> 0
---   fib4(2) -> 2
---   fib4(3) -> 0
---   fib4(n) -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
---
--- Compute the element efficiently, and do not use recursion.
--- The result is guaranteed to fit in a 64-bit integer.
---
--- Examples:
---   M.fib4(5) --> 4
---   M.fib4(6) --> 8
---   M.fib4(7) --> 14
---
---@param n integer the index of the element (n >= 0)
---@return integer
function M.fib4(n)
  local a, b, c, d = 0, 0, 2, 0
  for _ = 1, n do
    a, b, c, d = b, c, d, a + b + c + d
  end
  return a
end

return M
