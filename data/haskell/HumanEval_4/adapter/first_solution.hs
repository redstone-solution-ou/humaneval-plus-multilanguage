module Solution (meanAbsoluteDeviation) where

-- | For a given list of input numbers, calculate the Mean Absolute Deviation
-- around the mean of this dataset.
--
-- Mean Absolute Deviation is the average absolute difference between each
-- element and a centerpoint (the mean in this case):
--
-- MAD = average | x - x_mean |
--
-- >>> meanAbsoluteDeviation [1.0, 2.0, 3.0, 4.0]
-- 1.0
meanAbsoluteDeviation :: [Double] -> Double
meanAbsoluteDeviation numbers = average [abs (x - mean) | x <- numbers]
  where
    mean = average numbers

-- | Arithmetic mean of a non-empty list.
average :: [Double] -> Double
average xs = sum xs / fromIntegral (length xs)
