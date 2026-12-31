local M = {}

--- Given a positive integer `n`, return the product of its odd digits.
--- Return 0 if all digits are even.
---
--- For example:
---
---     digits(1)   --> 1
---     digits(4)   --> 0
---     digits(235) --> 15
---
---@param n integer
---@return integer
function M.digits(n)
  local product = 1
  local has_odd = false
  while n > 0 do
    local digit = n % 10
    if digit % 2 == 1 then
      product = product * digit
      has_odd = true
    end
    n = n // 10
  end
  return has_odd and product or 0
end

return M
