module Solution (startsOneEnds) where

-- | Given a positive integer @n@, return the count of the @n@-digit
-- positive integers that start or end with 1.
startsOneEnds :: Int -> Integer
startsOneEnds n
  | n <= 1 = 1
  | otherwise = 18 * 10 ^ (n - 2)
