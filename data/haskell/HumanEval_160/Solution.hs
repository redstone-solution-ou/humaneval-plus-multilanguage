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
doAlgebra _ [] = error "doAlgebra: no operands"
doAlgebra operators (x : xs) = uncurry sumLoop (term x (zip operators xs))

-- The rest of an expression: each operator with its right operand.
type Rest = [(String, Integer)]

-- Additions and subtractions, left-associative.
sumLoop :: Integer -> Rest -> Integer
sumLoop acc [] = acc
sumLoop acc ((op, y) : rest) =
  let (v, rest') = term y rest
  in case op of
       "+" -> sumLoop (acc + v) rest'
       "-" -> sumLoop (acc - v) rest'
       _   -> error ("doAlgebra: unknown operator " ++ show op)

-- A maximal chain of multiplications and floor divisions, left-associative.
term :: Integer -> Rest -> (Integer, Rest)
term x = uncurry productLoop . power x

productLoop :: Integer -> Rest -> (Integer, Rest)
productLoop acc (("*", y) : rest) =
  let (v, rest') = power y rest
  in productLoop (acc * v) rest'
productLoop acc (("//", y) : rest) =
  let (v, rest') = power y rest
  in productLoop (acc `div` v) rest'
productLoop acc rest = (acc, rest)

-- A maximal chain of exponentiations, right-associative.
power :: Integer -> Rest -> (Integer, Rest)
power x (("**", y) : rest) =
  let (v, rest') = power y rest
  in (x ^ v, rest')
power x rest = (x, rest)
