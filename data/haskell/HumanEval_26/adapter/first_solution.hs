module Solution (removeDuplicates) where

import qualified Data.IntMap.Strict as IntMap

-- | From a list of integers, remove all elements that occur more than once.
-- Keep the order of the elements left the same as in the input.
--
-- >>> removeDuplicates [1, 2, 3, 2, 4]
-- [1,3,4]
removeDuplicates :: [Int] -> [Int]
removeDuplicates numbers = filter occursOnce numbers
  where
    counts :: IntMap.IntMap Int
    counts = IntMap.fromListWith (+) [(n, 1) | n <- numbers]

    occursOnce :: Int -> Bool
    occursOnce n = IntMap.findWithDefault 0 n counts == 1
