module Solution (derivative) where

-- | The argument holds the coefficients of a polynomial, in order of
-- increasing degree: @[a0, a1, a2, ...]@ represents
-- @a0 + a1 * x + a2 * x^2 + ...@.
--
-- Return the derivative of this polynomial in the same form.
--
-- >>> derivative [3, 1, 2, 4, 5]
-- [1.0,4.0,12.0,20.0]
--
-- >>> derivative [1, 2, 3]
-- [2.0,6.0]
derivative :: [Double] -> [Double]
derivative xs = zipWith (*) (iterate (+ 1) 1) (drop 1 xs)
