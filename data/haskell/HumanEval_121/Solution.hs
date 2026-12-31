module Solution (solution) where

-- | Given a non-empty list of integers, return the sum of all of the odd
-- elements that are in even positions (positions are counted from 0).
--
-- Examples:
--
-- >>> solution [5, 8, 7, 1]
-- 12
-- >>> solution [3, 3, 3, 3, 3]
-- 9
-- >>> solution [30, 13, 24, 321]
-- 0
solution :: [Int] -> Int
solution = sum . filter odd . evenPositions

-- | The elements at positions 0, 2, 4, ...
evenPositions :: [a] -> [a]
evenPositions (x : _ : rest) = x : evenPositions rest
evenPositions xs = xs
