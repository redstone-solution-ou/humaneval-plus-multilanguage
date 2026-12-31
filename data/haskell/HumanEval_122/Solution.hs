module Solution (addElements) where

-- | Given a non-empty list of integers @xs@ and an integer @k@, return the
-- sum of the elements with at most two digits among the first @k@ elements
-- of @xs@. The minus sign of a negative number does not count as a digit.
--
-- Example:
--
-- >>> addElements [111, 21, 3, 4000, 5, 6, 7, 8, 9] 4
-- 24
--
-- (the sum of 21 and 3)
--
-- Constraints:
--
-- 1. @1 <= length xs <= 100@
-- 2. @1 <= k <= length xs@
addElements :: [Int] -> Int -> Int
addElements xs k = sum (filter hasAtMostTwoDigits (take k xs))

hasAtMostTwoDigits :: Int -> Bool
hasAtMostTwoDigits x = x > -100 && x < 100
