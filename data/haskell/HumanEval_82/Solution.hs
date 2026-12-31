module Solution (primeLength) where

-- | Return 'True' if the length of the given string is a prime number,
-- and 'False' otherwise.
--
-- Examples:
--
-- >>> primeLength "Hello"
-- True
-- >>> primeLength "abcdcba"
-- True
-- >>> primeLength "kittens"
-- True
-- >>> primeLength "orange"
-- False
primeLength :: String -> Bool
primeLength = isPrime . length

isPrime :: Int -> Bool
isPrime n = n >= 2 && all (\d -> n `mod` d /= 0) (takeWhile (\d -> d * d <= n) [2 ..])
