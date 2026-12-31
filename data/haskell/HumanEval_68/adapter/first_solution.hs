module Solution (pluck) where

-- | Given a list representing a branch of a tree that has non-negative
-- integer nodes, your task is to pluck one of the nodes and return it.
--
-- The plucked node should be the node with the smallest even value.
-- If multiple nodes with the same smallest even value are found, return
-- the node that has the smallest index.
--
-- The plucked node should be returned in a list, @[smallestValue, index]@,
-- where the index is 0-based. If there are no even values or the given list
-- is empty, return @[]@.
--
-- Example 1: 2 is the smallest even value, and it has index 1.
--
-- >>> pluck [4, 2, 3]
-- [2,1]
--
-- Example 2: 2 is the smallest even value, and it has index 1.
--
-- >>> pluck [1, 2, 3]
-- [2,1]
--
-- Example 3:
--
-- >>> pluck []
-- []
--
-- Example 4: 0 is the smallest even value, but there are two zeros, so we
-- choose the first zero, which has the smallest index.
--
-- >>> pluck [5, 0, 3, 0, 4, 2]
-- [0,1]
--
-- Constraints:
--
-- * The list has at most 10000 nodes.
-- * Every node value is at least 0.
pluck :: [Int] -> [Int]
pluck nodes =
  case filter (even . fst) (zip nodes [0 ..]) of
    [] -> []
    evens -> let (value, index) = minimum evens in [value, index]
