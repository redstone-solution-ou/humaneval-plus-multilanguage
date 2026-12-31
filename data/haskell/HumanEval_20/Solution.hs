module Solution (findClosestElements) where

import Data.List (minimumBy, tails)
import Data.Ord (comparing)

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
findClosestElements numbers = minimumBy (comparing distance) (orderedPairs numbers)
  where
    distance (a, b) = b - a

-- | All pairs of elements at distinct positions, in list order, each one as
-- (smaller, larger).
orderedPairs :: [Double] -> [(Double, Double)]
orderedPairs xs = [(min a b, max a b) | (a : rest) <- tails xs, b <- rest]
