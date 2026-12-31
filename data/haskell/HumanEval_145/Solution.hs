module Solution (orderByPoints) where

import Data.Char (digitToInt)
import Data.List (sortOn)

-- | Write a function which sorts the given list of integers
-- in ascending order according to the sum of their digits.
-- Note: if there are several items with similar sum of their digits,
-- order them based on their index in the original list.
--
-- For example:
--
-- >>> orderByPoints [1, 11, -1, -11, -12]
-- [-1,-11,1,-12,11]
--
-- >>> orderByPoints []
-- []
orderByPoints :: [Int] -> [Int]
orderByPoints nums = sortOn digitSum nums

-- | Sum of the decimal digits; the leading digit of a negative number
-- counts as negative.
digitSum :: Int -> Int
digitSum n = case show n of
  '-' : d : ds -> sum (map digitToInt ds) - digitToInt d
  ds -> sum (map digitToInt ds)
