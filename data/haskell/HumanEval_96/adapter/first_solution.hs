module Solution (countUpTo) where

-- | Given a non-negative integer @n@, return all the prime numbers that are
-- strictly less than @n@, in ascending order.
--
-- Examples:
--
-- >>> countUpTo 5
-- [2,3]
--
-- >>> countUpTo 11
-- [2,3,5,7]
--
-- >>> countUpTo 0
-- []
--
-- >>> countUpTo 20
-- [2,3,5,7,11,13,17,19]
--
-- >>> countUpTo 1
-- []
--
-- >>> countUpTo 18
-- [2,3,5,7,11,13,17]
countUpTo :: Int -> [Int]
countUpTo n = takeWhile (< n) primes

-- | The infinite list of primes, by trial division by smaller primes.
primes :: [Int]
primes = 2 : filter isPrime [3, 5 ..]

-- | Primality test for odd integers greater than 2.
isPrime :: Int -> Bool
isPrime k = all (\p -> k `mod` p /= 0) (takeWhile (\p -> p * p <= k) primes)
