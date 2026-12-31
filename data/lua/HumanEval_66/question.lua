local M = {}

--- Returns the sum of the ASCII codes of the uppercase letters ("A" to "Z") in a string.
--- All other characters are ignored.
---
--- Examples:
---   digit_sum("")        --> 0
---   digit_sum("abAB")    --> 131
---   digit_sum("abcCd")   --> 67
---   digit_sum("helloE")  --> 69
---   digit_sum("woArBld") --> 131
---   digit_sum("aAaaaXa") --> 153
---
---@param s string
---@return integer
function M.digit_sum(s)
  error("not implemented")
end

return M
