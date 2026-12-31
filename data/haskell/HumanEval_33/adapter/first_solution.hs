module Solution (sortThird) where

import Data.List (sort)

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
sortThird xs = replaceThirds xs (sort (everyThird xs))

-- | The elements at the indices that are divisible by three.
everyThird :: [a] -> [a]
everyThird [] = []
everyThird (y : ys) = y : everyThird (drop 2 ys)

-- | Replaces the elements at the indices that are divisible by three with
-- the elements of the second list, in order.
replaceThirds :: [a] -> [a] -> [a]
replaceThirds (_ : ys) (z : zs) = z : kept ++ replaceThirds rest zs
  where
    (kept, rest) = splitAt 2 ys
replaceThirds ys _ = ys
