module Solution (largestPrimeFactor) where

-- | Return the largest prime factor of @n@.
-- Assume that @n > 1@ and that @n@ is not a prime.
--
-- >>> largestPrimeFactor 13195
-- 29
-- >>> largestPrimeFactor 2048
-- 2
largestPrimeFactor :: Int -> Int
largestPrimeFactor n = go n 2
  where
    -- Invariant: m > 1 and m has no prime factor below p.
    go :: Int -> Int -> Int
    go m p
      | p * p > m = m
      | m `mod` p == 0 = go (m `div` p) p
      | otherwise = go m (p + 1)
