module Solution (canArrange) where

-- | Return the largest (zero-based) index of an element that is not greater
-- than or equal to the element immediately preceding it. If no such element
-- exists, return @-1@. The given list does not contain duplicate values.
--
-- Examples:
--
-- >>> canArrange [1, 2, 4, 3, 5]
-- 3
-- >>> canArrange [1, 2, 3]
-- -1
canArrange :: Ord a => [a] -> Int
canArrange = error "not implemented"
