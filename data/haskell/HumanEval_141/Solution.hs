module Solution (fileNameCheck) where

import Data.Char (isAlpha, isAscii)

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
fileNameCheck fileName
  | isValid fileName = "Yes"
  | otherwise = "No"

-- The first character is a letter of the Latin alphabet, 'a' to 'z' or 'A' to
-- 'Z': a letter with an accent is not one. The extension is everything after
-- the first dot, so matching it against the allowed extensions also rules out
-- a second dot.
isValid :: String -> Bool
isValid fileName =
  case break (== '.') fileName of
    (stem@(first : _), '.' : extension) ->
      isAscii first
        && isAlpha first
        && extension `elem` ["txt", "exe", "dll"]
        && length (filter (`elem` ['0' .. '9']) stem) <= 3
    _ -> False
