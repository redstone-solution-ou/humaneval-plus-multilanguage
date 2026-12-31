module Solution (truncateNumber) where

-- | A positive floating point number can be decomposed into an integer part
-- (the largest integer not greater than the number) and decimals (the
-- leftover part, always smaller than 1).
--
-- Return the decimal part of the number.
--
-- >>> truncateNumber 3.5
-- 0.5
truncateNumber :: Double -> Double
truncateNumber number = number - fromInteger (floor number)
