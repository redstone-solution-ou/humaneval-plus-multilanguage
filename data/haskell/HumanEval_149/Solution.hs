module Solution (sortedListSum) where

import Data.List (sortOn)

-- | Remove the strings of odd length from a list of strings, and return the
-- remaining strings in sorted order.
--
-- The result is in ascending order of string length. Strings of the same
-- length are in alphabetical order (the 'Ord' order of 'String').
-- The list may contain duplicates, and the result keeps them.
--
-- Examples:
--
-- >>> sortedListSum ["aa", "a", "aaa"]
-- ["aa"]
--
-- >>> sortedListSum ["ab", "a", "aaa", "cd"]
-- ["ab","cd"]
sortedListSum :: [String] -> [String]
sortedListSum = sortOn (\s -> (length s, s)) . filter (even . length)
