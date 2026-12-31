module Solution (greatestCommonDivisor) where

-- | Return the greatest common divisor of two integers @a@ and @b@.
--
-- >>> greatestCommonDivisor 3 5
-- 1
-- >>> greatestCommonDivisor 25 15
-- 5
greatestCommonDivisor :: Int -> Int -> Int
greatestCommonDivisor a b = go (abs a) (abs b)
  where
    go x 0 = x
    go x y = go y (x `rem` y)
