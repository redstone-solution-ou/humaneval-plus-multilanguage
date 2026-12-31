module Solution (skjkasdkd) where

import Data.List (find, sortOn)
import Data.Ord (Down (..))

-- | Given a list of integers, find the largest prime value in it and return
-- the sum of its decimal digits.
--
-- You may assume that the list contains at least one prime.
--
-- Examples:
--
-- >>> skjkasdkd [0,3,2,1,3,5,7,4,5,5,5,2,181,32,4,32,3,2,32,324,4,3]
-- 10
-- >>> skjkasdkd [1,0,1,8,2,4597,2,1,3,40,1,2,1,2,4,2,5,1]
-- 25
-- >>> skjkasdkd [1,3,1,32,5107,34,83278,109,163,23,2323,32,30,1,9,3]
-- 13
-- >>> skjkasdkd [0,724,32,71,99,32,6,0,5,91,83,0,5,6]
-- 11
-- >>> skjkasdkd [0,81,12,3,1,21]
-- 3
-- >>> skjkasdkd [0,8,1,2,1,7]
-- 7
skjkasdkd :: [Int] -> Int
skjkasdkd xs = maybe 0 digitSum (find isPrime (sortOn Down xs))

-- | Primality by trial division up to the square root.
isPrime :: Int -> Bool
isPrime n
  | n < 2 = False
  | n < 4 = True
  | even n = False
  | otherwise = go 3
  where
    go :: Int -> Bool
    go d
      | d * d > n = True
      | n `rem` d == 0 = False
      | otherwise = go (d + 2)

-- | Sum of the decimal digits of a non-negative integer.
digitSum :: Int -> Int
digitSum 0 = 0
digitSum n = r + digitSum q
  where
    (q, r) = n `quotRem` 10
