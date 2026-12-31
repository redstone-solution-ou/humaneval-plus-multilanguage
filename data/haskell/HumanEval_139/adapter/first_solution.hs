module Solution (specialFactorial) where

-- | The Brazilian factorial is defined as:
--
-- > brazilianFactorial n = n! * (n-1)! * (n-2)! * ... * 1!
--
-- where @n > 0@.
--
-- Given an integer @n@, return the special (Brazilian) factorial of @n@.
--
-- For example:
--
-- >>> specialFactorial 4
-- 288
specialFactorial :: Int -> Integer
specialFactorial n = product (scanl1 (*) [1 .. toInteger n])
