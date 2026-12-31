module Solution (chooseNum) where

-- | Given two positive numbers @x@ and @y@, return the biggest even integer
-- in the inclusive range @[x, y]@. If there is no such number, return @-1@.
--
-- Examples:
--
-- >>> chooseNum 12 15
-- 14
--
-- >>> chooseNum 13 12
-- -1
chooseNum :: Int -> Int -> Int
chooseNum x y
  | largestEven >= x = largestEven
  | otherwise = -1
  where
    largestEven = if even y then y else y - 1
