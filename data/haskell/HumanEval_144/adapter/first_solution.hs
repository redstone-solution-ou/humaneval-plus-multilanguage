module Solution (simplify) where

-- | Decide whether the product of two fractions is a whole number.
--
-- Both @x@ and @n@ are string representations of a fraction, in the format
-- @\<numerator\>/\<denominator\>@, where both the numerator and the denominator
-- are positive whole numbers. The result is 'True' if @x * n@ evaluates to a
-- whole number and 'False' otherwise.
--
-- You can assume that @x@ and @n@ are valid fractions, and do not have zero
-- as denominator.
--
-- >>> simplify "1/5" "5/1"
-- True
--
-- >>> simplify "1/6" "2/1"
-- False
--
-- >>> simplify "7/10" "10/2"
-- False
simplify :: String -> String -> Bool
simplify x n = (xNum * nNum) `mod` (xDen * nDen) == 0
  where
    (xNum, xDen) = parseFraction x
    (nNum, nDen) = parseFraction n

-- | Parse @"a/b"@ into its numerator and denominator. 'Integer' keeps the
-- products exact.
parseFraction :: String -> (Integer, Integer)
parseFraction s = (read num, read (drop 1 rest))
  where
    (num, rest) = break (== '/') s
