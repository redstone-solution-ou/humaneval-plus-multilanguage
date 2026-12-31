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
findZero xs = bracket 1
  where
    f = poly xs

    -- Widen [-r, r] until the polynomial changes sign on it.
    bracket :: Double -> Double
    bracket r
      | signum flo * signum fhi > 0 = bracket (2 * r)
      | otherwise = bisect (-r) flo r fhi
      where
        flo = f (-r)
        fhi = f r

    -- Bisect until the two ends are adjacent doubles.
    bisect :: Double -> Double -> Double -> Double -> Double
    bisect lo flo hi fhi
      | flo == 0 = lo
      | fhi == 0 = hi
      | mid <= lo || mid >= hi = if abs flo <= abs fhi then lo else hi
      | signum fmid == signum flo = bisect mid fmid hi fhi
      | otherwise = bisect lo flo mid fmid
      where
        mid = (lo + hi) / 2
        fmid = f mid
