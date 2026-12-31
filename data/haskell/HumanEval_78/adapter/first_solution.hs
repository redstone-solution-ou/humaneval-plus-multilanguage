module Solution (hexKey) where

-- | Count the hexadecimal digits of a number that are primes.
--
-- The number is given as a string of hexadecimal digits
-- (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F). A prime is a natural
-- number greater than 1 that is not a product of two smaller natural
-- numbers: 2, 3, 5, 7, 11, 13, 17, ...
--
-- So the digits to count are 2, 3, 5, 7, B (decimal 11) and D (decimal 13).
--
-- You may assume that the input is always correct or the empty string, and
-- that the symbols A, B, C, D, E, F are always uppercase.
--
-- Examples:
--
-- >>> hexKey "AB"
-- 1
-- >>> hexKey "1077E"
-- 2
-- >>> hexKey "ABED1A33"
-- 4
-- >>> hexKey "123456789ABCDEF0"
-- 6
-- >>> hexKey "2020"
-- 2
hexKey :: String -> Int
hexKey num = length (filter isPrimeDigit num)

-- | Whether a hexadecimal digit is a prime number.
isPrimeDigit :: Char -> Bool
isPrimeDigit c = c `elem` "2357BD"
