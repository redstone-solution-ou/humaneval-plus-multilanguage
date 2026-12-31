module Solution (isPrime) where

-- | Return 'True' if the given number is prime, and 'False' otherwise.
--
-- >>> isPrime 6
-- False
-- >>> isPrime 101
-- True
-- >>> isPrime 11
-- True
-- >>> isPrime 13441
-- True
-- >>> isPrime 61
-- True
-- >>> isPrime 4
-- False
-- >>> isPrime 1
-- False
isPrime :: Int -> Bool
isPrime n
  | n < 2 = False
  | n < 4 = True
  | even n = False
  | otherwise = noOddDivisorFrom 3 n

-- | Check that an odd number has no odd divisor from @d@ up to its square root.
noOddDivisorFrom :: Int -> Int -> Bool
noOddDivisorFrom d n
  | d > n `quot` d = True
  | n `rem` d == 0 = False
  | otherwise = noOddDivisorFrom (d + 2) n
