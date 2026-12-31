local M = {}

--- Builds an algebraic expression from a list of operators and a list of
--- operands, and returns the value of this expression.
---
--- The expression is operands[1] operators[1] operands[2] operators[2] ...
---
--- The basic algebra operations:
---   "+"   addition
---   "-"   subtraction
---   "*"   multiplication
---   "//"  floor division
---   "**"  exponentiation (written `^` in Lua, but exact on integers here)
---
--- The usual precedence applies: "**" binds tightest and is right-associative,
--- then "*" and "//", then "+" and "-", which are left-associative.
---
--- Example:
---   M.do_algebra({"+", "*", "-"}, {2, 3, 4, 5})  --> 9
---   -- because 2 + 3 * 4 - 5 == 9
---
--- Notes:
---   * The length of `operators` is the length of `operands` minus one.
---   * `operands` holds non-negative integers.
---   * There is at least one operator, and there are at least two operands.
---   * The expression never divides by zero.
---   * The result is exact and fits in a 64-bit integer, but intermediate
---     values may exceed 64 bits (for example 5 // 10 ** 30 is 0).
---
---@param operators string[]
---@param operands integer[]
---@return integer
function M.do_algebra(operators, operands)
  error("not implemented")
end

return M
