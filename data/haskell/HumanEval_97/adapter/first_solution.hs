module Solution (multiplyUnitDigits) where

-- | Return the product of the unit digits of two integers.
--
-- The unit digit of a negative number is the last digit of its decimal
-- representation, without the sign: the unit digit of @-15@ is @5@.
--
-- Examples:
--
-- >>> multiplyUnitDigits 148 412
-- 16
-- >>> multiplyUnitDigits 19 28
-- 72
-- >>> multiplyUnitDigits 2020 1851
-- 0
-- >>> multiplyUnitDigits 14 (-15)
-- 20
multiplyUnitDigits :: Int -> Int -> Int
multiplyUnitDigits a b = unitDigit a * unitDigit b

-- | The last decimal digit of a number, ignoring its sign.
unitDigit :: Int -> Int
unitDigit n = abs (n `rem` 10)
