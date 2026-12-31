module Solution (countNums) where

import Data.Char (digitToInt)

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
countNums xs = length (filter ((> 0) . sum . signedDigits) xs)

-- | The decimal digits of a number, the first one negated if the number
-- is negative.
signedDigits :: Integer -> [Int]
signedDigits n = case map digitToInt (show (abs n)) of
  d : ds | n < 0 -> negate d : ds
  ds -> ds
