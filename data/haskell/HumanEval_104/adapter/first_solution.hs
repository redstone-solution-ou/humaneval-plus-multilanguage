module Solution (uniqueDigits) where

import Data.List (sort)

-- | Given a list of positive integers, return a sorted list of all
-- elements that do not have any even digit.
--
-- Note: the returned list should be sorted in increasing order.
--
-- For example:
--
-- >>> uniqueDigits [15, 33, 1422, 1]
-- [1,15,33]
-- >>> uniqueDigits [152, 323, 1422, 10]
-- []
uniqueDigits :: [Int] -> [Int]
uniqueDigits xs = sort (filter allDigitsOdd xs)

-- | Whether every decimal digit of a positive integer is odd.
allDigitsOdd :: Int -> Bool
allDigitsOdd = all (`elem` "13579") . show
