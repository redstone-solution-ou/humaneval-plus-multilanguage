module Solution (circularShift) where

-- | Circular shift the digits of the integer @x@: shift the digits right by
-- @shift@ and return the result as a string.
--
-- If @shift@ is greater than the number of digits, return the digits reversed.
--
-- >>> circularShift 12 1
-- "21"
-- >>> circularShift 12 2
-- "12"
circularShift :: Integer -> Integer -> String
circularShift x shift
  | shift > toInteger n = reverse digits
  | otherwise = back ++ front
  where
    digits = show x
    n = length digits
    (front, back) = splitAt (n - fromInteger shift) digits
