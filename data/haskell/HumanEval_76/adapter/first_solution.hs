module Solution (isSimplePower) where

-- | Decide whether a number @x@ is a simple power of @n@.
--
-- @x@ is a simple power of @n@ if @n ^ k == x@ for some non-negative
-- integer @k@. Both numbers may be zero or negative, and they may be
-- larger than 64 bits.
--
-- For example:
--
-- >>> isSimplePower 1 4
-- True
-- >>> isSimplePower 2 2
-- True
-- >>> isSimplePower 8 2
-- True
-- >>> isSimplePower 3 2
-- False
-- >>> isSimplePower 3 1
-- False
-- >>> isSimplePower 5 3
-- False
isSimplePower :: Integer -> Integer -> Bool
isSimplePower x n
  | x == 1 = True
  | abs n <= 1 = x == n
  | otherwise = x `elem` takeWhile ((<= abs x) . abs) (iterate (* n) n)
