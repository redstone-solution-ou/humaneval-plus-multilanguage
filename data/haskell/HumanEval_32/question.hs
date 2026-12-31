module Solution (findZero, poly) where

-- | Evaluates the polynomial with coefficients @xs@ at the point @x@:
--
-- > xs !! 0 + xs !! 1 * x + xs !! 2 * x^2 + ... + xs !! n * x^n
poly :: [Double] -> Double -> Double
poly xs x = sum (zipWith term [0 :: Int ..] xs)
  where
    term i coeff = coeff * x ** fromIntegral i

-- | @xs@ are the coefficients of a polynomial, constant term first.
-- 'findZero' finds an @x@ such that @poly xs x = 0@.
-- It returns only one zero, even if there are many.
-- Moreover, 'findZero' only takes a list @xs@ that has an even number of
-- coefficients and a non-zero last (highest-degree) coefficient, as this
-- guarantees a solution.
--
-- f(x) = 1 + 2x
--
-- >>> fromIntegral (round (findZero [1, 2] * 100)) / 100
-- -0.5
--
-- (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
--
-- >>> fromIntegral (round (findZero [-6, 11, -6, 1] * 100)) / 100
-- 1.0
findZero :: [Double] -> Double
findZero xs = error "not implemented"
