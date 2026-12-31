local M = {}

--- You're a hungry rabbit, and you have already eaten a certain number of
--- carrots, but now you need to eat more carrots to complete the day's meals.
---
--- Return an array of two integers:
---   { total number of carrots eaten after your meals,
---     number of carrots left after your meals }
---
--- If there are not enough remaining carrots, you will eat all the remaining
--- carrots, but will still be hungry.
---
--- Examples:
---   M.eat(5, 6, 10)  --> {11, 4}
---   M.eat(4, 8, 9)   --> {12, 1}
---   M.eat(1, 10, 10) --> {11, 0}
---   M.eat(2, 11, 5)  --> {7, 0}
---
--- Constraints:
---   * 0 <= number <= 1000
---   * 0 <= need <= 1000
---   * 0 <= remaining <= 1000
---
--- Have fun :)
---
---@param number integer the number of carrots that you have eaten
---@param need integer the number of carrots that you need to eat
---@param remaining integer the number of remaining carrots that exist in stock
---@return integer[]
function M.eat(number, need, remaining)
  local eaten = math.min(need, remaining)
  return { number + eaten, remaining - eaten }
end

return M
