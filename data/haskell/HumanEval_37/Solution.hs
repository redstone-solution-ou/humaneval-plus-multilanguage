module Solution (sortEven) where

import Data.List (sort)

-- | Take a list @xs@ and return a list @ys@ such that @ys@ is identical to
-- @xs@ at the odd indices, while its values at the even indices are the
-- values at the even indices of @xs@, but sorted in ascending order.
-- Indices start at 0.
--
-- >>> sortEven [1, 2, 3]
-- [1,2,3]
--
-- >>> sortEven [5, 6, 3, 4]
-- [3,6,5,4]
sortEven :: [Int] -> [Int]
sortEven xs = interleave (sort evens) odds
  where
    (evens, odds) = deinterleave xs

-- | Split a list into the values at its even indices and at its odd indices.
deinterleave :: [a] -> ([a], [a])
deinterleave = foldr (\x (evens, odds) -> (x : odds, evens)) ([], [])

-- | Alternate the values of two lists, starting with the first list.
interleave :: [a] -> [a] -> [a]
interleave [] ys = ys
interleave (x : xs) ys = x : interleave ys xs
