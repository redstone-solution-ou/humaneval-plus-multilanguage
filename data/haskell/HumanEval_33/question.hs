module Solution (sortThird) where

-- | Takes a list @xs@ and returns a list that is identical to @xs@ at the
-- (zero-based) indices that are not divisible by three, while its values at
-- the indices that are divisible by three are the values of @xs@ at those
-- same indices, but sorted in ascending order.
--
-- >>> sortThird [1, 2, 3]
-- [1,2,3]
--
-- >>> sortThird [5, 6, 3, 4, 8, 9, 2]
-- [2,6,3,4,8,9,5]
sortThird :: [Int] -> [Int]
sortThird xs = error "not implemented"
