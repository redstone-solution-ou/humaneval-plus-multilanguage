module Solution (specialFilter) where

-- | Return the number of elements in the list that are greater than 10 and
-- whose first and last digits are both odd (1, 3, 5, 7, 9).
--
-- >>> specialFilter [15, -73, 14, -15]
-- 1
--
-- >>> specialFilter [33, -2, -3, 45, 21, 109]
-- 2
specialFilter :: [Int] -> Int
specialFilter nums = length (filter isSpecial nums)

-- | Whether a number is greater than 10 with odd first and last digits.
isSpecial :: Int -> Bool
isSpecial n = n > 10 && odd n && odd (firstDigit n)

-- | The most significant decimal digit of a non-negative number.
firstDigit :: Int -> Int
firstDigit = until (< 10) (`div` 10)
