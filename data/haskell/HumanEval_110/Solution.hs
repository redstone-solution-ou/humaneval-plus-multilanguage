module Solution (exchange) where

-- | Given two lists of numbers, determine whether it is possible to exchange
-- elements between them so that the first list contains only even numbers.
--
-- There is no limit on the number of elements exchanged between the two lists.
-- Return @"YES"@ if every element of the first list can be made even this way,
-- and @"NO"@ otherwise.
--
-- Both input lists are assumed to be non-empty.
--
-- >>> exchange [1, 2, 3, 4] [1, 2, 3, 4]
-- "YES"
--
-- >>> exchange [1, 2, 3, 4] [1, 5, 3, 4]
-- "NO"
exchange :: [Int] -> [Int] -> String
exchange xs ys
  | countBy even ys >= countBy odd xs = "YES"
  | otherwise = "NO"

-- | Count the elements that satisfy a predicate.
countBy :: (a -> Bool) -> [a] -> Int
countBy p = length . filter p
