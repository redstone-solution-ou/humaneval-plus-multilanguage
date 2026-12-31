local M = {}

--- Given an integer, returns the number of even digits and the number of odd
--- digits in its decimal representation. The sign is ignored.
---
--- Examples:
---   even_odd_count(-12) --> 1, 1
---   even_odd_count(123) --> 1, 2
---
---@param num integer
---@return integer even the number of even digits
---@return integer odd the number of odd digits
function M.even_odd_count(num)
  local even, odd = 0, 0
  -- Work on the text: math.abs(math.mininteger) would overflow.
  for digit in string.format("%d", num):gmatch("%d") do
    if tonumber(digit) % 2 == 0 then
      even = even + 1
    else
      odd = odd + 1
    end
  end
  return even, odd
end

return M
