module Solution (search) where

-- | Given a non-empty list of positive integers, return the greatest integer
-- that is greater than zero and whose frequency is greater than or equal to
-- the value of the integer itself. The frequency of an integer is the number
-- of times it appears in the list.
--
-- If no such value exists, return @-1@.
--
-- Examples:
--
-- >>> search [4, 1, 2, 2, 3, 1]
-- 2
-- >>> search [1, 2, 2, 3, 3, 3, 4, 4, 4]
-- 3
-- >>> search [5, 5, 4, 4, 4]
-- -1
search :: [Int] -> Int
search xs = error "not implemented"
