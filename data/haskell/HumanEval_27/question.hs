module Solution (flipCase) where

-- | For a given string, flip lowercase characters to uppercase and uppercase
-- to lowercase.
--
-- The string may contain non-ASCII text. A character is a Unicode code point
-- (a 'Char'), not a byte or a UTF-16 unit. Characters that are neither
-- lowercase nor uppercase (including titlecase letters) stay unchanged.
--
-- The full Unicode case mappings apply, so one character can become several:
-- @\'ß\'@ becomes @\"SS\"@. An uppercase sigma @\'Σ\'@ becomes the final form
-- @\'ς\'@ at the end of a word, and @\'σ\'@ elsewhere (the Unicode
-- Final_Sigma rule, applied to the input string).
--
-- >>> flipCase "Hello"
-- "hELLO"
flipCase :: String -> String
flipCase string = error "not implemented"
