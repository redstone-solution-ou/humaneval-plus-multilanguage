module Solution (monotonic) where

-- | Return 'True' if the elements of the list are monotonically increasing
-- or decreasing (equal neighbours are allowed), and 'False' otherwise.
--
-- >>> monotonic [1, 2, 4, 20]
-- True
-- >>> monotonic [1, 20, 4, 10]
-- False
-- >>> monotonic [4, 1, 0, -10]
-- True
monotonic :: [Int] -> Bool
monotonic xs = pairwise (<=) || pairwise (>=)
  where
    pairwise cmp = and (zipWith cmp xs (drop 1 xs))
