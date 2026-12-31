module Solution (sumProduct) where

-- | For a given list of integers, return a pair consisting of the sum and the
-- product of all the integers in the list.
-- The empty sum should be equal to 0 and the empty product should be equal to 1.
--
-- >>> sumProduct []
-- (0,1)
-- >>> sumProduct [1, 2, 3, 4]
-- (10,24)
sumProduct :: [Int] -> (Int, Int)
sumProduct numbers = (sum numbers, product numbers)
