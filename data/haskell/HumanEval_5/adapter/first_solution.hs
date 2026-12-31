module Solution (intersperse) where

-- | Insert the number @delimiter@ between every two consecutive elements of
-- the input list @numbers@.
--
-- >>> intersperse [] 4
-- []
--
-- >>> intersperse [1, 2, 3] 4
-- [1,4,2,4,3]
intersperse :: [Int] -> Int -> [Int]
intersperse [] _ = []
intersperse (x : xs) delimiter = x : concatMap (\y -> [delimiter, y]) xs
