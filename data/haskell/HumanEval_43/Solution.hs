module Solution (pairsSumToZero) where

import qualified Data.IntSet as IntSet

-- | 'pairsSumToZero' takes a list of integers.
-- It returns 'True' if there are two distinct elements in the list (that is,
-- two elements at different positions) that sum to zero, and 'False'
-- otherwise.
--
-- >>> pairsSumToZero [1, 3, 5, 0]
-- False
-- >>> pairsSumToZero [1, 3, -2, 1]
-- False
-- >>> pairsSumToZero [1, 2, 3, 7]
-- False
-- >>> pairsSumToZero [2, 4, -5, 3, 5, 7]
-- True
-- >>> pairsSumToZero [1]
-- False
pairsSumToZero :: [Int] -> Bool
pairsSumToZero xs = go IntSet.empty xs
  where
    go _ [] = False
    go seen (y : ys)
      | IntSet.member (negate y) seen = True
      | otherwise = go (IntSet.insert y seen) ys
