module Solution (primeFib) where

-- | @primeFib n@ is the @n@-th number (counting from 1) that is both a
-- Fibonacci number and prime.
--
-- You may assume that @n >= 1@ and that the result fits in an 'Int'.
--
-- >>> primeFib 1
-- 2
-- >>> primeFib 2
-- 3
-- >>> primeFib 3
-- 5
-- >>> primeFib 4
-- 13
-- >>> primeFib 5
-- 89
primeFib :: Int -> Int
primeFib n = fromInteger (filter isPrime fibs !! (n - 1))

-- | The infinite list of Fibonacci numbers.
fibs :: [Integer]
fibs = 0 : 1 : zipWith (+) fibs (tail' fibs)
  where
    tail' = drop 1

-- | Miller-Rabin primality test. With these bases it is deterministic for
-- every number below 3.3e24, which covers the whole range of 'Int'.
isPrime :: Integer -> Bool
isPrime n
  | n < 2 = False
  | n `elem` bases = True
  | any (\p -> n `mod` p == 0) bases = False
  | otherwise = all passes bases
  where
    bases = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]
    (s, d) = split 0 (n - 1)

    split :: Int -> Integer -> (Int, Integer)
    split k m
      | even m = split (k + 1) (m `div` 2)
      | otherwise = (k, m)

    passes a =
      let x = powMod a d n
          squares = take s (iterate (\y -> y * y `mod` n) x)
       in x == 1 || (n - 1) `elem` squares

-- | @powMod b e m@ is @b ^ e `mod` m@, by repeated squaring.
powMod :: Integer -> Integer -> Integer -> Integer
powMod b e m = go (b `mod` m) e 1
  where
    go _ 0 acc = acc
    go x k acc =
      let acc' = if odd k then acc * x `mod` m else acc
       in acc' `seq` go (x * x `mod` m) (k `div` 2) acc'
