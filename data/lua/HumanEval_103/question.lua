local M = {}

--- Computes the average of the integers from n through m (including n and m),
--- rounds it to the nearest integer, and converts that to binary.
---
--- An average that is exactly halfway between two integers is rounded to the
--- even one (for example, 26.5 is rounded to 26).
---
--- The result is a string of binary digits with the prefix "0b" and no leading
--- zeros. If n is greater than m, the result is the integer -1.
---
--- Examples:
---   rounded_avg(1, 5)   --> "0b11"
---   rounded_avg(7, 5)   --> -1
---   rounded_avg(10, 20) --> "0b1111"
---   rounded_avg(20, 33) --> "0b11010"
---
---@param n integer a positive integer
---@param m integer a positive integer
---@return string|integer
function M.rounded_avg(n, m)
  error("not implemented")
end

return M
