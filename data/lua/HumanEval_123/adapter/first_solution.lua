local M = {}

--- Given a positive integer n, return a sorted list that has the odd numbers
--- in the Collatz sequence of n.
---
--- The Collatz conjecture is a conjecture in mathematics that concerns a
--- sequence defined as follows: start with any positive integer n. Then each
--- term is obtained from the previous term as follows: if the previous term is
--- even, the next term is one half of the previous term. If the previous term
--- is odd, the next term is 3 times the previous term plus 1. The conjecture is
--- that no matter what value of n, the sequence will always reach 1.
---
--- Note:
---   1. The Collatz sequence of 1 is {1}.
---   2. The returned list is sorted in increasing order.
---   3. n and all the odd numbers of the sequence fit in a 64-bit signed
---      integer, but an even term (3 times an odd term plus 1) may not fit.
---
--- For example:
---   -- The Collatz sequence for 5 is {5, 16, 8, 4, 2, 1}, so the odd numbers
---   -- are only 1 and 5.
---   M.get_odd_collatz(5)  --> {1, 5}
---
---@param n integer
---@return integer[]
function M.get_odd_collatz(n)
  local odds = {}
  while n ~= 1 do
    if n & 1 == 0 then
      n = n >> 1
    else
      odds[#odds + 1] = n
      -- (3n + 1) / 2 for an odd n, without computing 3n + 1. The value is
      -- below 2^64, and the logical shift above reads it as unsigned.
      n = n + (n >> 1) + 1
    end
  end
  odds[#odds + 1] = 1
  table.sort(odds)
  return odds
end

return M
