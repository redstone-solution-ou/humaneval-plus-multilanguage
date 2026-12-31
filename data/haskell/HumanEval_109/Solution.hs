module Solution (moveOneBall) where

-- | Determine whether a list of integers can be sorted in non-decreasing
-- order by performing only right shift operations on it, any number of times
-- (including zero).
--
-- One right shift operation moves every element of the list by one position
-- to the right; the last element moves to the front of the list.
--
-- Return 'True' if the sorted list can be obtained this way, and 'False'
-- otherwise. For the empty list, return 'True'.
--
-- Note: the elements of the list are guaranteed to be unique.
--
-- Examples:
--
-- >>> moveOneBall [3, 4, 5, 1, 2]
-- True
--
-- Explanation: after 2 right shift operations, the list is in non-decreasing
-- order.
--
-- >>> moveOneBall [3, 5, 4, 1, 2]
-- False
--
-- Explanation: no number of right shift operations puts the list in
-- non-decreasing order.
moveOneBall :: [Int] -> Bool
moveOneBall xs = length (filter id descents) <= 1
  where
    -- A list is a rotation of a sorted list exactly when, read as a cycle,
    -- it goes down at most once.
    descents = zipWith (>) xs (drop 1 xs ++ take 1 xs)
