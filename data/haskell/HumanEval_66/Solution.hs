module Solution (digitSum) where

import Data.Char (isUpperCase, ord)

-- | Return the sum of the character codes (ASCII codes) of the uppercase
-- characters of a string. All other characters are ignored.
--
-- >>> digitSum ""
-- 0
-- >>> digitSum "abAB"
-- 131
-- >>> digitSum "abcCd"
-- 67
-- >>> digitSum "helloE"
-- 69
-- >>> digitSum "woArBld"
-- 131
-- >>> digitSum "aAaaaXa"
-- 153
digitSum :: String -> Int
digitSum s = sum (map ord (filter isUpperCase s))
