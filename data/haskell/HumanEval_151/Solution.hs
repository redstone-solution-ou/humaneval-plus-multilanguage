module Solution (Number (..), doubleTheDifference) where

-- | A number in the input list: either an integer or a floating-point number.
data Number
  = IntNum Int
  | DoubleNum Double
  deriving (Eq, Show)

-- | Given a list of numbers, return the sum of squares of the numbers
-- in the list that are odd. Ignore numbers that are negative or not integers.
--
-- Every 'DoubleNum' counts as "not an integer", even when it has no
-- fractional part (for example @DoubleNum 3.0@).
--
-- >>> doubleTheDifference [IntNum 1, IntNum 3, IntNum 2, IntNum 0]  -- 1 + 9 + 0 + 0
-- 10
-- >>> doubleTheDifference [IntNum (-1), IntNum (-2), IntNum 0]
-- 0
-- >>> doubleTheDifference [IntNum 9, IntNum (-2)]
-- 81
-- >>> doubleTheDifference [IntNum 0]
-- 0
--
-- If the input list is empty, return 0.
doubleTheDifference :: [Number] -> Int
doubleTheDifference xs = sum [n * n | IntNum n <- xs, n > 0, odd n]
