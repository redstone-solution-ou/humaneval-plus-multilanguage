module Solution (median) where

import Data.List (sort)

-- | Return the median of the elements of a non-empty list.
--
-- The list is not necessarily sorted. When it has an even number of
-- elements, the median is the mean of the two middle elements.
--
-- >>> median [3, 1, 2, 4, 5]
-- 3.0
-- >>> median [-10, 4, 6, 1000, 10, 20]
-- 8.0
median :: [Double] -> Double
median xs
  | null xs = error "median: empty list"
  | odd n = sorted !! mid
  | otherwise = (sorted !! (mid - 1) + sorted !! mid) / 2
  where
    sorted = sort xs
    n = length xs
    mid = n `div` 2
