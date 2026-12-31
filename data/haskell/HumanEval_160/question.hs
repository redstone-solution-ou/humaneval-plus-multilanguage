module Solution (doAlgebra) where

-- | Given a list of operators and a list of integers, build the algebraic
-- expression obtained by placing each operator between two consecutive
-- operands, and return the value of this expression.
--
-- The basic algebra operations:
--
--   Addition ( "+" )
--   Subtraction ( "-" )
--   Multiplication ( "*" )
--   Floor division ( "//" ), which rounds toward negative infinity
--   Exponentiation ( "**" )
--
-- The usual precedence rules apply: "**" binds tightest and is
-- right-associative, then come "*" and "//", then "+" and "-", which are
-- all left-associative.
--
-- Example:
--
-- For the operators ["+", "*", "-"] and the operands [2, 3, 4, 5], the
-- expression is 2 + 3 * 4 - 5, and the result is 9.
--
-- >>> doAlgebra ["+", "*", "-"] [2, 3, 4, 5]
-- 9
--
-- Note:
--
--   The length of the operator list is equal to the length of the operand
--   list minus one.
--   The operands are non-negative integers.
--   The operator list has at least one operator, and the operand list has at
--   least two operands.
doAlgebra :: [String] -> [Integer] -> Integer
doAlgebra operators operands = error "not implemented"
