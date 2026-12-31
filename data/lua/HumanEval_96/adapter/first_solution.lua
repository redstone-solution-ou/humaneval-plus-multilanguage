local M = {}

--- Returns the prime numbers that are less than `n`, in ascending order.
---
--- Examples:
---   count_up_to(5)  --> {2, 3}
---   count_up_to(11) --> {2, 3, 5, 7}
---   count_up_to(0)  --> {}
---   count_up_to(20) --> {2, 3, 5, 7, 11, 13, 17, 19}
---   count_up_to(1)  --> {}
---   count_up_to(18) --> {2, 3, 5, 7, 11, 13, 17}
---
---@param n integer a non-negative integer
---@return integer[] primes the sequence of the primes below `n`
function M.count_up_to(n)
  local primes = {}
  local composite = {}
  for i = 2, n - 1 do
    if not composite[i] then
      primes[#primes + 1] = i
      for j = i * i, n - 1, i do
        composite[j] = true
      end
    end
  end
  return primes
end

return M
