module Solution (largestDivisor) where

-- | For a given number @n@ (at least 2), find the largest number that
-- divides @n@ evenly and is smaller than @n@.
--
-- >>> largestDivisor 15
-- 5
largestDivisor :: Int -> Int
largestDivisor n = n `div` smallestFactor n

-- | The smallest factor of a number that is greater than 1.
smallestFactor :: Int -> Int
smallestFactor n = go 2
  where
    go d
      | d * d > n = n
      | n `mod` d == 0 = d
      | otherwise = go (d + 1)
