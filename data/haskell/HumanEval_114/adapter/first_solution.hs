module Solution (minSubArraySum) where

-- | Given a non-empty list of integers, find the minimum sum of any
-- non-empty contiguous sublist.
--
-- >>> minSubArraySum [2, 3, 4, 1, 2, 4]
-- 1
--
-- >>> minSubArraySum [-1, -2, -3]
-- -6
minSubArraySum :: [Int] -> Int
minSubArraySum nums = minimum (scanl1 step nums)
  where
    -- Minimum sum of a sublist that ends at the current element.
    step best x = min x (best + x)
