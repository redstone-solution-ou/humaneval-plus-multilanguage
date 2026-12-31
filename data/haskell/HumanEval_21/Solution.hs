module Solution (rescaleToUnit) where

-- | Given a list of numbers (of at least two elements), apply a linear
-- transform to that list, such that the smallest number becomes 0 and the
-- largest becomes 1.
--
-- >>> rescaleToUnit [1.0, 2.0, 3.0, 4.0, 5.0]
-- [0.0,0.25,0.5,0.75,1.0]
rescaleToUnit :: [Double] -> [Double]
rescaleToUnit numbers = map rescale numbers
  where
    lo = minimum numbers
    hi = maximum numbers
    rescale x = (x - lo) / (hi - lo)
