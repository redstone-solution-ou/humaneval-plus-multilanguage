module Solution (fibfib) where

-- | The FibFib number sequence is a sequence similar to the Fibonacci
-- sequence that is defined as follows:
--
-- > fibfib 0 == 0
-- > fibfib 1 == 0
-- > fibfib 2 == 1
-- > fibfib n == fibfib (n-1) + fibfib (n-2) + fibfib (n-3)
--
-- Efficiently compute the @n@-th element of the FibFib number sequence,
-- for a non-negative @n@.
--
-- >>> fibfib 1
-- 0
-- >>> fibfib 5
-- 4
-- >>> fibfib 8
-- 24
fibfib :: Int -> Integer
fibfib n = go n 0 0 1

-- | Advance the window of three consecutive elements the given number of
-- times, and return its first element.
go :: Int -> Integer -> Integer -> Integer -> Integer
go k a b c
  | k <= 0 = a
  | otherwise = let d = a + b + c in d `seq` go (k - 1) b c d
