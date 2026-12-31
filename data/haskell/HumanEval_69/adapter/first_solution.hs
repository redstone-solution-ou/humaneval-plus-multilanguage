module Solution (search) where

import qualified Data.Map.Strict as Map

-- | Given a non-empty list of positive integers, return the greatest integer
-- that is greater than zero and whose frequency is greater than or equal to
-- the value of the integer itself. The frequency of an integer is the number
-- of times it appears in the list.
--
-- If no such value exists, return @-1@.
--
-- Examples:
--
-- >>> search [4, 1, 2, 2, 3, 1]
-- 2
-- >>> search [1, 2, 2, 3, 3, 3, 4, 4, 4]
-- 3
-- >>> search [5, 5, 4, 4, 4]
-- -1
search :: [Int] -> Int
search xs = maximum (-1 : [x | (x, n) <- Map.toList (frequencies xs), x > 0, n >= x])

-- | Count how many times each integer appears in the list.
frequencies :: [Int] -> Map.Map Int Int
frequencies xs = Map.fromListWith (+) [(x, 1) | x <- xs]
