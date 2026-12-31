module Solution (fib4) where

import qualified Data.List as List

-- | The Fib4 number sequence is a sequence similar to the Fibonacci sequence
-- that is defined as follows:
--
-- * @fib4 0 = 0@
-- * @fib4 1 = 0@
-- * @fib4 2 = 2@
-- * @fib4 3 = 0@
-- * @fib4 n = fib4 (n-1) + fib4 (n-2) + fib4 (n-3) + fib4 (n-4)@ for @n >= 4@
--
-- Write a function to efficiently compute the @n@-th element of the Fib4
-- number sequence, for @n >= 0@. Do not implement the recurrence by direct
-- recursion.
--
-- >>> fib4 5
-- 4
-- >>> fib4 6
-- 8
-- >>> fib4 7
-- 14
fib4 :: Int -> Integer
fib4 n = first (List.foldl' step (0, 0, 2, 0) [1 .. n])
  where
    first (a, _, _, _) = a

-- | Slide the window of four consecutive elements by one position.
step :: (Integer, Integer, Integer, Integer) -> Int -> (Integer, Integer, Integer, Integer)
step (a, b, c, d) _ = e `seq` (b, c, d, e)
  where
    e = a + b + c + d
