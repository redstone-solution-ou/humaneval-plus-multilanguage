module Solution (intersection) where

-- | You are given two intervals, where each interval is a pair of integers.
-- For example, @interval = (start, end) = (1, 2)@.
--
-- The given intervals are closed, which means that the interval
-- @(start, end)@ includes both @start@ and @end@.
-- For each given interval, it is assumed that its start is less than or
-- equal to its end.
--
-- Your task is to determine whether the length of the intersection of these
-- two intervals is a prime number.
--
-- For example, the intersection of the intervals @(1, 3)@ and @(2, 4)@ is
-- @(2, 3)@, whose length is 1, which is not a prime number.
--
-- If the length of the intersection is a prime number, return @\"YES\"@,
-- otherwise return @\"NO\"@.
-- If the two intervals don't intersect, return @\"NO\"@.
--
-- Examples:
--
-- >>> intersection (1, 2) (2, 3)
-- "NO"
-- >>> intersection (-1, 1) (0, 4)
-- "NO"
-- >>> intersection (-3, -1) (-5, 5)
-- "YES"
intersection :: (Int, Int) -> (Int, Int) -> String
intersection (start1, end1) (start2, end2)
  | isPrime (min end1 end2 - max start1 start2) = "YES"
  | otherwise = "NO"

-- | Primality by trial division; numbers below 2 are not prime.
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
