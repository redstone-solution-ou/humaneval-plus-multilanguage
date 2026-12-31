module Solution (rightAngleTriangle) where

-- | Given the lengths of the three sides of a triangle, return 'True' if the
-- three sides form a right-angled triangle, 'False' otherwise.
--
-- A right-angled triangle is a triangle in which one angle is a right angle,
-- or 90 degrees. The sides can be given in any order, and the lengths are
-- compared exactly, without a tolerance.
--
-- Examples:
--
-- >>> rightAngleTriangle 3 4 5
-- True
-- >>> rightAngleTriangle 1 2 3
-- False
rightAngleTriangle :: Double -> Double -> Double -> Bool
rightAngleTriangle a b c =
  a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2
  where
    a2 = a * a
    b2 = b * b
    c2 = c * c
