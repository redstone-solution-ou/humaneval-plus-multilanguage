module Solution (willItFly) where

-- | Decide whether the object @q@ will fly.
--
-- The object @q@ will fly if it is balanced (it is a palindromic list) and
-- the sum of its elements is less than or equal to the maximum possible
-- weight @w@.
--
-- Examples:
--
-- >>> willItFly [1, 2] 5
-- False
--
-- 1+2 is less than the maximum possible weight, but it's unbalanced.
--
-- >>> willItFly [3, 2, 3] 1
-- False
--
-- It's balanced, but 3+2+3 is more than the maximum possible weight.
--
-- >>> willItFly [3, 2, 3] 9
-- True
--
-- 3+2+3 is less than the maximum possible weight, and it's balanced.
--
-- >>> willItFly [3] 5
-- True
--
-- 3 is less than the maximum possible weight, and it's balanced.
willItFly :: [Int] -> Int -> Bool
willItFly q w = isPalindrome q && sum q <= w

-- | Whether a list reads the same forwards and backwards.
isPalindrome :: [Int] -> Bool
isPalindrome xs = xs == reverse xs
