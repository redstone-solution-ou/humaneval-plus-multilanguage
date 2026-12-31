module Solution (getRow) where

-- | You are given two-dimensional data as a nested list, which is similar to
-- a matrix; however, unlike in a matrix, each row may contain a different
-- number of columns.
--
-- Given the rows and an integer @x@, find all the occurrences of @x@ and
-- return the list of their coordinates, @[(r1, c1), (r2, c2), ...]@, such that
-- each pair is a coordinate @(row, column)@, both starting with 0.
--
-- Sort the coordinates by row in ascending order, and sort the coordinates
-- of the same row by column in descending order.
--
-- Examples:
--
-- >>> getRow [[1,2,3,4,5,6], [1,2,3,4,1,6], [1,2,3,4,5,1]] 1
-- [(0,0),(1,4),(1,0),(2,5),(2,0)]
--
-- >>> getRow [] 1
-- []
--
-- >>> getRow [[], [1], [1,2,3]] 3
-- [(2,2)]
getRow :: [[Int]] -> Int -> [(Int, Int)]
getRow rows x =
  [ (r, c)
  | (r, row) <- zip [0 ..] rows
  , (c, value) <- reverse (zip [0 ..] row)
  , value == x
  ]
