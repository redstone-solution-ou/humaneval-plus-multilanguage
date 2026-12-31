module Solution (unique) where

import qualified Data.Set as Set

-- | Return the sorted unique elements of a list.
--
-- >>> unique [5, 3, 5, 2, 3, 3, 9, 0, 123]
-- [0,2,3,5,9,123]
unique :: Ord a => [a] -> [a]
unique xs = Set.toAscList (Set.fromList xs)
