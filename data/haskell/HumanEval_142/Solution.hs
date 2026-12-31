module Solution (sumSquares) where

-- | Transform the entries of a list of integers according to their
-- (zero-based) index, and return the sum of all the resulting entries:
--
-- * an entry whose index is a multiple of 3 is squared;
-- * an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
-- * every other entry is left unchanged.
--
-- Examples:
--
-- >>> sumSquares [1, 2, 3]
-- 6
-- >>> sumSquares []
-- 0
-- >>> sumSquares [-1, -5, 2, -1, -5]
-- -126
sumSquares :: [Integer] -> Integer
sumSquares xs = sum (zipWith transform [0 ..] xs)

-- | Transform one entry according to its index.
transform :: Int -> Integer -> Integer
transform i x
  | i `mod` 3 == 0 = x * x
  | i `mod` 4 == 0 = x * x * x
  | otherwise = x
