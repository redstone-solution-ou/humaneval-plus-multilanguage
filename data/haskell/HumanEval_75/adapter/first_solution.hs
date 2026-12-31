module Solution (isMultiplyPrime) where

-- | Returns 'True' if the given number is the product of exactly three prime
-- numbers (not necessarily distinct), and 'False' otherwise.
--
-- The given number is less than 100. It may be zero or negative, in which
-- case the result is 'False'.
--
-- Example (30 = 2 * 3 * 5):
--
-- >>> isMultiplyPrime 30
-- True
isMultiplyPrime :: Int -> Bool
isMultiplyPrime a = a > 1 && length (primeFactors a) == 3

-- | The prime factors of a positive number, with multiplicity, in ascending
-- order.
primeFactors :: Int -> [Int]
primeFactors = go 2
  where
    go p n
      | n < 2 = []
      | p * p > n = [n]
      | n `mod` p == 0 = p : go p (n `div` p)
      | otherwise = go (p + 1) n
