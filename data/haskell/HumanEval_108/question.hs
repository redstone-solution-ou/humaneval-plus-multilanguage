module Solution (countNums) where

-- | Count the elements of a list of integers whose sum of digits is
-- greater than 0.
--
-- If a number is negative, then its first signed digit is negative:
-- for example, @-123@ has the signed digits @-1@, @2@ and @3@.
--
-- >>> countNums []
-- 0
-- >>> countNums [-1, 11, -11]
-- 1
-- >>> countNums [1, 1, 2]
-- 3
countNums :: [Integer] -> Int
countNums xs = error "not implemented"
