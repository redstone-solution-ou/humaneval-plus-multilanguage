module Solution (evenOddCount) where

import Data.Char (digitToInt)
import Data.List (partition)

-- | Given an integer, return a pair that holds the number of even decimal
-- digits and the number of odd decimal digits, in that order. The sign of the
-- integer is not a digit.
--
-- Examples:
--
-- >>> evenOddCount (-12)
-- (1,1)
-- >>> evenOddCount 123
-- (1,2)
evenOddCount :: Integer -> (Int, Int)
evenOddCount num = (length evens, length odds)
  where
    (evens, odds) = partition (even . digitToInt) (show (abs num))
