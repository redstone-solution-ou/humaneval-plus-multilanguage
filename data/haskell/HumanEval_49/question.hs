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
modp n p = error "not implemented"
