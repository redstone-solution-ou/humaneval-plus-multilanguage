local M = {}

--- Everyone knows the Fibonacci sequence, it was studied deeply by
--- mathematicians in the last couple of centuries. However, what people don't
--- know is the Tribonacci sequence.
--- The Tribonacci sequence is defined by the recurrence:
---   tri(1) = 3
---   tri(n) = 1 + n / 2, if n is even.
---   tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
--- For example:
---   tri(2) = 1 + (2 / 2) = 2
---   tri(4) = 3
---   tri(3) = tri(2) + tri(1) + tri(4)
---          = 2 + 3 + 3 = 8
--- You are given a non-negative integer n, and you have to return a table (a
--- sequence) with the first n + 1 numbers of the Tribonacci sequence, that is,
--- the numbers from tri(0) to tri(n).
---
--- Examples:
---   M.tri(3) --> {1, 3, 2, 8}
---
---@param n integer
---@return number[]
function M.tri(n)
  error("not implemented")
end

return M
