module Solution (f) where

-- | Given @n@, return a list of size @n@ in which the element at position @i@
-- is the factorial of @i@ if @i@ is even, or the sum of the numbers from 1 to
-- @i@ otherwise. Positions @i@ start from 1.
--
-- The factorial of @i@ is the product of the numbers from 1 to @i@
-- (@1 * 2 * ... * i@).
--
-- Example:
--
-- >>> f 5
-- [1,2,6,24,15]
f :: Int -> [Integer]
f n = take n (zipWith3 pick [1 ..] factorials triangulars)

-- | Choose the factorial at even positions and the sum at odd positions.
pick :: Integer -> Integer -> Integer -> Integer
pick i factorial triangular
  | even i = factorial
  | otherwise = triangular

-- | The factorials of 1, 2, 3, ...
factorials :: [Integer]
factorials = scanl1 (*) [1 ..]

-- | The sums of the numbers from 1 to 1, 2, 3, ...
triangulars :: [Integer]
triangulars = scanl1 (+) [1 ..]
