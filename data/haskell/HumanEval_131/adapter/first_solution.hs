module Solution (digits) where

import Data.Char (digitToInt)

-- | Given a positive integer @n@, return the product of its odd digits.
-- Return 0 if all digits are even.
--
-- For example:
--
-- >>> digits 1
-- 1
-- >>> digits 4
-- 0
-- >>> digits 235
-- 15
digits :: Integer -> Integer
digits n
  | null odds = 0
  | otherwise = product odds
  where
    odds = filter odd (map (toInteger . digitToInt) (show n))
