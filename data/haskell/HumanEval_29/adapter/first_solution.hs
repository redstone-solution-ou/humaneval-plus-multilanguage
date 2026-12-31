module Solution (filterByPrefix) where

import Data.List (isPrefixOf)

-- | Filter a list of strings, keeping only the ones that start with the given
-- prefix. The kept strings stay in their original order, and duplicates are
-- preserved.
--
-- The strings may contain non-ASCII text. A character is a Unicode code point
-- (a 'Char'), not a byte or a UTF-16 unit.
--
-- >>> filterByPrefix [] "a"
-- []
--
-- >>> filterByPrefix ["abc", "bcd", "cde", "array"] "a"
-- ["abc","array"]
filterByPrefix :: [String] -> String -> [String]
filterByPrefix strings prefix = filter (prefix `isPrefixOf`) strings
