module Solution (xOrY) where

-- | A simple program which should return the value of @x@ if @n@ is
-- a prime number and should return the value of @y@ otherwise.
--
-- Examples:
--
-- >>> xOrY 7 34 12
-- 34
-- >>> xOrY 15 8 5
-- 5
xOrY :: Int -> Int -> Int -> Int
xOrY n x y
  | isPrime n = x
  | otherwise = y

-- | Primality test by trial division up to the square root.
isPrime :: Int -> Bool
isPrime n
  | n < 2 = False
  | n < 4 = True
  | even n = False
  | otherwise = go 3
  where
    go d
      | d > n `quot` d = True
      | n `rem` d == 0 = False
      | otherwise = go (d + 2)
