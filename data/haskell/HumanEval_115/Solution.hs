module Solution (maxFill) where

-- | You are given a rectangular grid of wells. Each row represents a single
-- well, and each @1@ in a row represents a single unit of water.
--
-- Each well has a corresponding bucket that can be used to extract water from
-- it, and all buckets have the same capacity.
--
-- Your task is to use the buckets to empty the wells. Return the number of
-- times you need to lower the buckets.
--
-- The first argument is the grid, the second one is the bucket capacity.
--
-- Examples:
--
-- >>> maxFill [[0,0,1,0], [0,1,0,0], [1,1,1,1]] 1
-- 6
--
-- >>> maxFill [[0,0,1,1], [0,0,0,0], [1,1,1,1], [0,1,1,1]] 2
-- 5
--
-- >>> maxFill [[0,0,0], [0,0,0]] 5
-- 0
--
-- Constraints:
--
-- * all wells have the same length
-- * 1 <= number of wells <= 10^2
-- * 1 <= length of each well <= 10^2
-- * each cell of the grid is 0 or 1
-- * 1 <= capacity <= 10
maxFill :: [[Int]] -> Int -> Int
maxFill grid capacity = sum (map (lowerings . sum) grid)
  where
    -- Number of buckets needed for the given units of water, rounded up.
    lowerings water = (water + capacity - 1) `div` capacity
