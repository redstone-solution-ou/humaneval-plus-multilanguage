local M = {}

--- Counts the mangoes in a basket of apples, oranges and mangoes.
---
--- The string `s` gives the number of apples and the number of oranges in the
--- basket, and `n` is the total number of fruits in the basket. Returns the
--- number of mangoes.
---
--- Examples:
---
---     M.fruit_distribution("5 apples and 6 oranges", 19)    --> 8   (19 - 5 - 6)
---     M.fruit_distribution("0 apples and 1 oranges", 3)     --> 2   (3 - 0 - 1)
---     M.fruit_distribution("2 apples and 3 oranges", 100)   --> 95  (100 - 2 - 3)
---     M.fruit_distribution("100 apples and 1 oranges", 120) --> 19  (120 - 100 - 1)
---
---@param s string the description of the apples and the oranges
---@param n integer the total number of fruits
---@return integer mangoes the number of mangoes
function M.fruit_distribution(s, n)
  local mangoes = n
  for digits in s:gmatch("%d+") do
    mangoes = mangoes - math.tointeger(tonumber(digits))
  end
  return mangoes
end

return M
