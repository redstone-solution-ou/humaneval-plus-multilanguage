module Solution (allPrefixes) where

import Data.List (inits)

-- | Return the list of all non-empty prefixes of the input string, from
-- shortest to longest. The empty string has no such prefixes, so the result
-- for it is the empty list.
--
-- A character is a Unicode code point (a Haskell 'Char'), not a byte or a
-- UTF-16 unit.
--
-- >>> allPrefixes "abc"
-- ["a","ab","abc"]
allPrefixes :: String -> [String]
allPrefixes string = drop 1 (inits string)
