module Solution (sumToN) where

-- | 'sumToN' sums the numbers from 1 to @n@.
--
-- >>> sumToN 30
-- 465
--
-- >>> sumToN 100
-- 5050
--
-- >>> sumToN 5
-- 15
--
-- >>> sumToN 10
-- 55
--
-- >>> sumToN 1
-- 1
sumToN :: Int -> Int
sumToN n
  | n < 1 = 0
  | even n = (n `div` 2) * (n + 1)
  | otherwise = n * ((n + 1) `div` 2)
