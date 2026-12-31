module Solution (minPath) where

import Data.List (transpose)

-- | Given a grid with @n@ rows and @n@ columns (@n >= 2@) and a positive
-- integer @k@, each cell of the grid contains a value. Every integer in the
-- range @[1, n * n]@ inclusive appears exactly once on the cells of the grid.
--
-- Find the minimum path of length @k@ in the grid. You can start from any
-- cell, and in each step you can move to any of the neighbor cells, in other
-- words, you can go to cells which share an edge with your current cell.
--
-- Please note that a path of length @k@ means visiting exactly @k@ cells (not
-- necessarily distinct). You CANNOT go off the grid.
--
-- A path @a@ (of length @k@) is considered less than a path @b@ (of length
-- @k@) if, after making the ordered lists of the values on the cells that @a@
-- and @b@ go through (let's call them @as@ and @bs@), @as@ is
-- lexicographically less than @bs@. In other words, there exists an index @i@
-- (@1 <= i <= k@) such that the @i@-th value of @as@ is less than the @i@-th
-- value of @bs@, and for any @j@ (@1 <= j < i@) the @j@-th values of @as@ and
-- @bs@ are equal.
--
-- It is guaranteed that the answer is unique.
-- Return the ordered list of the values on the cells that the minimum path
-- goes through.
--
-- Examples:
--
-- >>> minPath [[1,2,3],[4,5,6],[7,8,9]] 3
-- [1,2,1]
--
-- >>> minPath [[5,9,3],[4,1,6],[7,8,2]] 1
-- [1]
minPath :: [[Int]] -> Int -> [Int]
minPath grid k = take k (cycle [1, smallestNeighbor])
  where
    -- The best path alternates between 1 and its smallest neighbor.
    smallestNeighbor = minimum (concatMap neighborsOfOne (grid ++ transpose grid))

-- | The values next to a 1 in a single row (or column).
neighborsOfOne :: [Int] -> [Int]
neighborsOfOne line =
  concat [[b | a == 1] ++ [a | b == 1] | (a, b) <- zip line (drop 1 line)]
