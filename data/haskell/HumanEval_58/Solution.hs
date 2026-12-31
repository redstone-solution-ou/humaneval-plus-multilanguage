module Solution (common) where

import qualified Data.Set as Set

-- | Return the sorted, unique elements that are common to two lists.
--
-- >>> common [1, 4, 3, 34, 653, 2, 5] [5, 7, 1, 5, 9, 653, 121]
-- [1,5,653]
--
-- >>> common [5, 3, 2, 8] [3, 2]
-- [2,3]
common :: [Int] -> [Int] -> [Int]
common xs ys = Set.toAscList (Set.intersection (Set.fromList xs) (Set.fromList ys))
