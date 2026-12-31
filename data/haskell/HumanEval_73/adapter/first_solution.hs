module Solution (smallestChange) where

-- | Given a list of integers, find the minimum number of elements that need to
-- be changed to make the list palindromic. A palindromic list is a list that
-- reads the same backwards and forwards. In one change, you can change one
-- element to any other element.
--
-- For example:
--
-- >>> smallestChange [1, 2, 3, 5, 4, 7, 9, 6]
-- 4
--
-- >>> smallestChange [1, 2, 3, 4, 3, 2, 2]
-- 1
--
-- >>> smallestChange [1, 2, 3, 2, 1]
-- 0
smallestChange :: [Int] -> Int
smallestChange xs = length (filter id mismatches)
  where
    half = length xs `div` 2
    mismatches = take half (zipWith (/=) xs (reverse xs))
