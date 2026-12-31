module Solution (modp) where

-- | Return @2^n@ modulo @p@ (be aware of numerics).
--
-- The exponent @n@ is non-negative and the modulus @p@ is positive.
--
-- >>> modp 3 5
-- 3
--
-- >>> modp 1101 101
-- 2
--
-- >>> modp 0 101
-- 1
--
-- >>> modp 3 11
-- 8
--
-- >>> modp 100 101
-- 1
modp :: Int -> Int -> Int
modp n p = fromInteger (powMod 2 n (toInteger p))

-- | Modular exponentiation by repeated squaring. It uses 'Integer' so that
-- the intermediate products cannot overflow.
powMod :: Integer -> Int -> Integer -> Integer
powMod base e m = go (base `mod` m) e (1 `mod` m)
  where
    go b k acc
      | k <= 0 = acc
      | odd k = acc `seq` go b' k' (acc * b `mod` m)
      | otherwise = go b' k' acc
      where
        b' = b * b `mod` m
        k' = k `div` 2
