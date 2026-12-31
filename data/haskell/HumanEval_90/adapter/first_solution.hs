module Solution (nextSmallest) where

import qualified Data.Set as Set

-- | You are given a list of integers.
-- Return the 2nd smallest distinct element of the list,
-- or 'Nothing' if there is no such element.
--
-- >>> nextSmallest [1, 2, 3, 4, 5]
-- Just 2
-- >>> nextSmallest [5, 1, 4, 3, 2]
-- Just 2
-- >>> nextSmallest []
-- Nothing
-- >>> nextSmallest [1, 1]
-- Nothing
nextSmallest :: [Int] -> Maybe Int
nextSmallest xs =
  case Set.toAscList (Set.fromList xs) of
    (_ : y : _) -> Just y
    _ -> Nothing
