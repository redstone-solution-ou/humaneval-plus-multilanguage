module Solution (tri) where

-- | Everyone knows the Fibonacci sequence, it was studied deeply by
-- mathematicians in the last couple of centuries. However, what people don't
-- know is the Tribonacci sequence, which is defined by the recurrence:
--
-- * @t(1) = 3@
-- * @t(n) = 1 + n / 2@, if @n@ is even
-- * @t(n) = t(n - 1) + t(n - 2) + t(n + 1)@, if @n@ is odd
--
-- For example:
--
-- * @t(2) = 1 + (2 / 2) = 2@
-- * @t(4) = 3@
-- * @t(3) = t(2) + t(1) + t(4) = 2 + 3 + 3 = 8@
--
-- Given a non-negative integer @n@, @tri n@ is the list of the first @n + 1@
-- numbers of the Tribonacci sequence, starting with @t(0)@.
--
-- >>> tri 3
-- [1.0,3.0,2.0,8.0]
tri :: Int -> [Double]
tri n = take (n + 1) terms

-- | The infinite Tribonacci sequence, starting with @t(0)@.
terms :: [Double]
terms = 1 : 3 : zipWith3 next [2 ..] terms (drop 1 terms)
  where
    next :: Int -> Double -> Double -> Double
    next i a b
      | even i = evenTerm i
      | otherwise = b + a + evenTerm (i + 1)

-- | The term at an even index.
evenTerm :: Int -> Double
evenTerm i = 1 + fromIntegral i / 2
