module Solution (sortArray) where

import Data.Bits (popCount)
import Data.List (sortOn)

-- | Sort a list of integers in ascending order of the number of ones in
-- their binary representation. Integers with the same number of ones are
-- sorted by their value, in ascending order.
--
-- For a negative integer, count the ones in the binary representation of
-- its absolute value.
--
-- >>> sortArray [1, 5, 2, 3, 4]
-- [1,2,4,3,5]
--
-- >>> sortArray [-2, -3, -4, -5, -6]
-- [-4,-2,-6,-5,-3]
--
-- >>> sortArray [1, 0, 2, 3, 4]
-- [0,1,2,4,3]
sortArray :: [Int] -> [Int]
sortArray xs = sortOn (\x -> (popCount (abs x), x)) xs
