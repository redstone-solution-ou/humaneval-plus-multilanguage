module Solution (solve) where

-- | Given a non-negative integer @n@, return the sum of its decimal digits,
-- written in binary.
--
-- The result is a string of binary digits without leading zeros
-- (@"0"@ when the sum is zero).
--
-- Constraints: @0 <= n <= 10000@.
--
-- Examples:
--
-- For @n = 1000@, the sum of the digits is 1, so the result is @"1"@.
-- For @n = 150@, the sum of the digits is 6, so the result is @"110"@.
-- For @n = 147@, the sum of the digits is 12, so the result is @"1100"@.
--
-- >>> solve 1000
-- "1"
-- >>> solve 150
-- "110"
-- >>> solve 147
-- "1100"
solve :: Int -> String
solve n = toBinary (digitSum n)

-- | Sum of the decimal digits of a non-negative integer.
digitSum :: Int -> Int
digitSum 0 = 0
digitSum k = k `mod` 10 + digitSum (k `div` 10)

-- | Binary representation of a non-negative integer, without leading zeros.
toBinary :: Int -> String
toBinary 0 = "0"
toBinary m = go m ""
  where
    go 0 acc = acc
    go k acc = go (k `div` 2) ((if odd k then '1' else '0') : acc)
