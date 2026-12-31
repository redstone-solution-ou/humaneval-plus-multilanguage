module Solution (isSorted) where

-- | Given a list of numbers, return whether or not they are sorted
-- in ascending order. If the list has more than one duplicate of the same
-- number (that is, a number that occurs more than twice), return 'False'.
-- Assume no negative numbers and only integers.
--
-- Examples:
--
-- >>> isSorted [5]
-- True
-- >>> isSorted [1, 2, 3, 4, 5]
-- True
-- >>> isSorted [1, 3, 2, 4, 5]
-- False
-- >>> isSorted [1, 2, 3, 4, 5, 6]
-- True
-- >>> isSorted [1, 2, 3, 4, 5, 6, 7]
-- True
-- >>> isSorted [1, 3, 2, 4, 5, 6, 7]
-- False
-- >>> isSorted [1, 2, 2, 3, 3, 4]
-- True
-- >>> isSorted [1, 2, 2, 2, 3, 4]
-- False
isSorted :: [Int] -> Bool
isSorted xs = ascending && noTriples
  where
    ascending = and (zipWith (<=) xs (drop 1 xs))
    -- In an ascending list, equal numbers are adjacent, so a number occurs
    -- more than twice exactly when it equals the one two places later.
    noTriples = and (zipWith (/=) xs (drop 2 xs))
