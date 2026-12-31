module Solution (fileNameCheck) where

-- | Check whether a string is a valid file name. The result is @"Yes"@ if the
-- name is valid, and @"No"@ otherwise.
--
-- A file name is valid if and only if all the following conditions are met:
--
-- * It contains no more than three digits (@\'0\'@ to @\'9\'@).
-- * It contains exactly one dot (@\'.\'@).
-- * The part before the dot is not empty, and it starts with a letter of the
--   Latin alphabet (@\'a\'@ to @\'z\'@ or @\'A\'@ to @\'Z\'@).
-- * The part after the dot is one of @"txt"@, @"exe"@ and @"dll"@.
--
-- A character is a Unicode code point (a 'Char'), not a byte or a UTF-16
-- unit.
--
-- Examples:
--
-- >>> fileNameCheck "example.txt"
-- "Yes"
--
-- The name must start with a letter of the Latin alphabet:
--
-- >>> fileNameCheck "1example.dll"
-- "No"
fileNameCheck :: String -> String
fileNameCheck fileName = error "not implemented"
