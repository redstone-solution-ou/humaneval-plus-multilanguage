module Solution (encodeShift, decodeShift) where

import Data.Char (chr, ord)

-- | Encode a string by shifting every character by 5 in the alphabet.
--
-- A character is a Unicode code point (a 'Char'), not a byte or a UTF-16 unit.
-- The shift wraps around modulo 26 relative to @\'a\'@, so the result always
-- consists of the letters @\'a\'@ to @\'z\'@.
encodeShift :: String -> String
encodeShift = map shift
  where
    shift ch = chr ((ord ch + 5 - ord 'a') `mod` 26 + ord 'a')

-- | Decode a string that was encoded with 'encodeShift'.
--
-- A character is a Unicode code point (a 'Char'), not a byte or a UTF-16 unit.
-- The input can also hold characters outside @\'a\'@ to @\'z\'@, including
-- non-ASCII ones. Every character, without exception, is shifted back by 5
-- with the same modulo 26 arithmetic on its code point as in 'encodeShift',
-- so the result always consists of the letters @\'a\'@ to @\'z\'@.
--
-- >>> decodeShift "clknfxdnox"
-- "xgfiasyijs"
decodeShift :: String -> String
decodeShift = map unshift
  where
    unshift ch = chr ((ord ch - 5 - ord 'a') `mod` 26 + ord 'a')
