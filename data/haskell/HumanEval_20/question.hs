module Solution (findClosestElements) where

-- | From a supplied list of numbers (of length at least two), select and
-- return the two that are closest to each other, in order
-- (smaller number, larger number).
--
-- If several pairs are equally close, return the pair that comes first in the
-- list: compare the pairs by the position of their earlier element, then by
-- the position of their later element.
--
-- >>> findClosestElements [1.0, 2.0, 3.0, 4.0, 5.0, 2.2]
-- (2.0,2.2)
-- >>> findClosestElements [1.0, 2.0, 3.0, 4.0, 5.0, 2.0]
-- (2.0,2.0)
findClosestElements :: [Double] -> (Double, Double)
findClosestElements numbers = error "not implemented"
