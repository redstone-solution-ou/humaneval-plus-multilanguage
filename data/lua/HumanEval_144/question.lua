local M = {}

--- Reports whether the product of two fractions is a whole number.
---
--- Both `x` and `n` are string representations of a fraction, in the format
--- `<numerator>/<denominator>`, where both the numerator and the denominator
--- are positive whole numbers.
---
--- You can assume that `x` and `n` are valid fractions, and that they do not
--- have zero as denominator.
---
--- Examples:
---
---     simplify("1/5", "5/1")   --> true
---     simplify("1/6", "2/1")   --> false
---     simplify("7/10", "10/2") --> false
---
---@param x string the first fraction
---@param n string the second fraction
---@return boolean whole true if x * n evaluates to a whole number, false otherwise
function M.simplify(x, n)
  error("not implemented")
end

return M
