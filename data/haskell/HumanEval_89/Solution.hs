module Solution (encrypt) where

import Data.Char (chr, ord)

-- | Encrypt a string by rotating the alphabet.
--
-- The alphabet is rotated so that each lowercase letter shifts down by two
-- multiplied by two places (four places in total), wrapping around from
-- @\'z\'@ to @\'a\'@. All other characters are left unchanged.
--
-- For example:
--
-- >>> encrypt "hi"
-- "lm"
-- >>> encrypt "asdfghjkl"
-- "ewhjklnop"
-- >>> encrypt "gf"
-- "kj"
-- >>> encrypt "et"
-- "ix"
encrypt :: String -> String
encrypt s = map rotate s

-- | Shift a lowercase ASCII letter by four places, and keep any other character.
rotate :: Char -> Char
rotate c
  | c >= 'a' && c <= 'z' = chr (ord 'a' + (ord c - ord 'a' + 2 * 2) `mod` 26)
  | otherwise = c
