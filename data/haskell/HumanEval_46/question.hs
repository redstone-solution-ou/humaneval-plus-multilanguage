module Solution (fib4) where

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
fib4 _ = error "not implemented"
