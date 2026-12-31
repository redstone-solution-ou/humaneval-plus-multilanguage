module Solution (hasCloseElements) where

import Data.List (sort)

-- | Check whether any two numbers in the given list are closer to each other
-- than the given threshold.
--
-- >>> hasCloseElements [1.0, 2.0, 3.0] 0.5
-- False
-- >>> hasCloseElements [1.0, 2.8, 3.0, 4.0, 5.0, 2.0] 0.3
-- True
hasCloseElements :: [Double] -> Double -> Bool
hasCloseElements numbers threshold = any (< threshold) (gaps (sort numbers))

-- | Differences between consecutive elements of an ascending list.
gaps :: [Double] -> [Double]
gaps xs = zipWith (-) (drop 1 xs) xs
