module Solution (add) where

-- | Given a non-empty list of integers, sum the even elements that are at
-- odd (zero-based) indices.
--
-- Examples:
--
-- >>> add [4, 2, 6, 7]
-- 2
add :: [Int] -> Int
add xs = sum (filter even (oddIndexed xs))

-- | The elements at odd (zero-based) indices.
oddIndexed :: [a] -> [a]
oddIndexed (_ : y : rest) = y : oddIndexed rest
oddIndexed _ = []
