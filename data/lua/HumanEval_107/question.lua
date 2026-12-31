local M = {}

--- Counts the even and the odd integer palindromes in the range from 1 to n,
--- inclusive, for a positive integer n.
---
--- Example 1:
---
---     local even, odd = M.even_odd_palindrome(3)
---     -- even == 1, odd == 2
---
---     The integer palindromes are 1, 2, 3. One of them is even, and two of
---     them are odd.
---
--- Example 2:
---
---     local even, odd = M.even_odd_palindrome(12)
---     -- even == 4, odd == 6
---
---     The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them
---     are even, and six of them are odd.
---
--- Notes:
---   1. 1 <= n <= 10^3
---   2. The function returns two values: the number of even palindromes, then
---      the number of odd palindromes.
---
---@param n integer
---@return integer even the number of even palindromes
---@return integer odd the number of odd palindromes
function M.even_odd_palindrome(n)
  error("not implemented")
end

return M
