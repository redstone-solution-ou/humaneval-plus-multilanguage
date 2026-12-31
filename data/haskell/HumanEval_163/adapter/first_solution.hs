module Solution (generateIntegers) where

-- | Given two positive integers @a@ and @b@, return the even digits between
-- @a@ and @b@ (inclusive), in ascending order. The bounds may be given in
-- either order.
--
-- For example:
--
-- >>> generateIntegers 2 8
-- [2,4,6,8]
--
-- >>> generateIntegers 8 2
-- [2,4,6,8]
--
-- >>> generateIntegers 10 14
-- []
generateIntegers :: Int -> Int -> [Int]
generateIntegers a b = filter inRange [2, 4, 6, 8]
  where
    lo = min a b
    hi = max a b
    inRange d = lo <= d && d <= hi
