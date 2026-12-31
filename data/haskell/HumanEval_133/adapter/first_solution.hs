module Solution (sumSquares) where

-- | Round each number in the list up to the nearest integer (its ceiling),
-- then return the sum of the squares of the rounded numbers.
--
-- Examples:
--
-- >>> sumSquares [1, 2, 3]
-- 14
-- >>> sumSquares [1, 4, 9]
-- 98
-- >>> sumSquares [1, 3, 5, 7]
-- 84
-- >>> sumSquares [1.4, 4.2, 0]
-- 29
-- >>> sumSquares [-2.4, 1, 1]
-- 6
sumSquares :: [Double] -> Int
sumSquares xs = sum (map (square . ceiling) xs)

square :: Int -> Int
square n = n * n
