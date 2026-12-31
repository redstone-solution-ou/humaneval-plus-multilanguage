module Solution (solve) where

-- | Swap the case of every letter of a string: lowercase letters become
-- uppercase and uppercase letters become lowercase. Every other character
-- stays as it is. If the string contains no letters at all, return the
-- string reversed instead.
--
-- A character is a Unicode code point (a 'Char'), not a byte or a UTF-16
-- unit. A letter is any Unicode letter, so a letter that has no case
-- counts as a letter, but stays as it is. Case conversion of each letter
-- uses the full Unicode case mapping, independently of its neighbours, so
-- one letter can become several characters: @\'ß\'@ becomes @\"SS\"@.
--
-- >>> solve "1234"
-- "4321"
--
-- >>> solve "ab"
-- "AB"
--
-- >>> solve "#a@C"
-- "#A@c"
solve :: String -> String
solve s = error "not implemented"
