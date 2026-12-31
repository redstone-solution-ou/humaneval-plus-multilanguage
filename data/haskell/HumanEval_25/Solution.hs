module Solution (factorize) where

-- | Return the prime factors of the given integer, in order from smallest to
-- largest.
--
-- Each factor is listed as many times as it appears in the factorization, so
-- the input number is equal to the product of all the factors.
--
-- >>> factorize 8
-- [2,2,2]
-- >>> factorize 25
-- [5,5]
-- >>> factorize 70
-- [2,5,7]
factorize :: Int -> [Int]
factorize n = go n 2
  where
    go :: Int -> Int -> [Int]
    go m d
      | m < 2 = []
      | d * d > m = [m]
      | r == 0 = d : go q d
      | otherwise = go m (if d == 2 then 3 else d + 2)
      where
        (q, r) = m `quotRem` d
