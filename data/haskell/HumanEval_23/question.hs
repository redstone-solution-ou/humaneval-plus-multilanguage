module Solution (strlen) where

-- | Return the length of the given string.
--
-- The length is the number of characters, where a character is a Unicode
-- code point (a Haskell 'Char'), not a byte or a UTF-16 unit.
--
-- >>> strlen ""
-- 0
-- >>> strlen "abc"
-- 3
strlen :: String -> Int
strlen string = error "not implemented"
