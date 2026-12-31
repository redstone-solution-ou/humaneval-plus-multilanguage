module Solution (howManyTimes) where

import Data.List (isPrefixOf, tails)

-- | Find how many times a given substring can be found in the original string.
-- Count overlapping cases.
--
-- The first argument is the original string, the second one is the substring.
--
-- >>> howManyTimes "" "a"
-- 0
-- >>> howManyTimes "aaa" "a"
-- 3
-- >>> howManyTimes "aaaa" "aa"
-- 3
howManyTimes :: String -> String -> Int
howManyTimes string substring =
  length (filter (substring `isPrefixOf`) (tails string))
