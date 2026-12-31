module Solution (sortArray) where

-- | Sort a list of non-negative integers. The order depends on the sum of the
-- first and the last element of the given list:
--
-- * if the sum is odd, the result is in ascending order;
-- * if the sum is even, the result is in descending order.
--
-- The empty list gives the empty list.
--
-- Examples:
--
-- >>> sortArray []
-- []
-- >>> sortArray [5]
-- [5]
-- >>> sortArray [2, 4, 3, 0, 1, 5]
-- [0,1,2,3,4,5]
-- >>> sortArray [2, 4, 3, 0, 1, 5, 6]
-- [6,5,4,3,2,1,0]
sortArray :: [Int] -> [Int]
sortArray = error "not implemented"
