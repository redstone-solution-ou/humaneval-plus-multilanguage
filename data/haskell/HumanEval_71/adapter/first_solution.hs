module Solution (triangleArea) where

-- | Given the lengths of the three sides of a triangle, return the area of
-- the triangle rounded to 2 decimal places if the three sides form a valid
-- triangle. Otherwise return @-1@.
--
-- Three sides make a valid triangle when the sum of any two sides is greater
-- than the third side.
--
-- >>> triangleArea 3 4 5
-- 6.0
-- >>> triangleArea 1 2 10
-- -1.0
triangleArea :: Double -> Double -> Double -> Double
triangleArea a b c
  | a + b <= c || a + c <= b || b + c <= a = -1
  | otherwise = roundTo2 (sqrt (s * (s - a) * (s - b) * (s - c)))
  where
    s = (a + b + c) / 2

-- | Round to 2 decimal places, based on the exact value of the double.
roundTo2 :: Double -> Double
roundTo2 x = fromIntegral hundredths / 100
  where
    hundredths = round (toRational x * 100) :: Integer
