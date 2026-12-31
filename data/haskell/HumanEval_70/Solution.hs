module Solution (strangeSortList) where

import Data.List (sort)

-- | Given a list of integers, return the list in strange order.
--
-- Strange sorting is when you start with the minimum value,
-- then the maximum of the remaining integers, then the minimum, and so on.
--
-- Examples:
--
-- >>> strangeSortList [1, 2, 3, 4]
-- [1,4,2,3]
--
-- >>> strangeSortList [5, 5, 5, 5]
-- [5,5,5,5]
--
-- >>> strangeSortList []
-- []
strangeSortList :: [Int] -> [Int]
strangeSortList xs = take (length xs) (interleave sorted (reverse sorted))
  where
    sorted = sort xs

-- | Alternate the elements of two lists, starting with the first list.
interleave :: [a] -> [a] -> [a]
interleave (a : as) bs = a : interleave bs as
interleave [] bs = bs
