module Solution (fib) where

-- | Return the n-th Fibonacci number, where @fib 0 == 0@ and @fib 1 == 1@.
--
-- >>> fib 10
-- 55
-- >>> fib 1
-- 1
-- >>> fib 8
-- 21
fib :: Int -> Int
fib n = go n 0 1
  where
    go :: Int -> Int -> Int -> Int
    go k a b
      | k <= 0 = a
      | otherwise = go (k - 1) b (a + b)
