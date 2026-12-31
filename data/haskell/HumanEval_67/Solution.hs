module Solution (fruitDistribution) where

import Data.Char (isDigit)

-- | You are given a string that describes the number of apples and oranges in
-- a basket of fruit, and the total number of fruits in the basket. The basket
-- contains only apples, oranges and mangoes. Return the number of mangoes in
-- the basket.
--
-- Examples:
--
-- >>> fruitDistribution "5 apples and 6 oranges" 19  -- 19 - 5 - 6
-- 8
-- >>> fruitDistribution "0 apples and 1 oranges" 3  -- 3 - 0 - 1
-- 2
-- >>> fruitDistribution "2 apples and 3 oranges" 100  -- 100 - 2 - 3
-- 95
-- >>> fruitDistribution "100 apples and 1 oranges" 120  -- 120 - 100 - 1
-- 19
fruitDistribution :: String -> Int -> Int
fruitDistribution description total = total - sum counts
  where
    counts = map read (filter (all isDigit) (words description))
