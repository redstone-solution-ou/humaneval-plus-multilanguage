module Solution (longest) where

import Data.List (foldl')

-- | Return the longest string of a list.
--
-- If several strings share the greatest length, return the first of them.
-- Return 'Nothing' if the list is empty.
--
-- The length of a string is its number of characters, where a character is a
-- Unicode code point (a 'Char'), not a byte or a UTF-16 unit. The strings may
-- contain non-ASCII text.
--
-- >>> longest []
-- Nothing
--
-- >>> longest ["a", "b", "c"]
-- Just "a"
--
-- >>> longest ["a", "bb", "ccc"]
-- Just "ccc"
longest :: [String] -> Maybe String
longest [] = Nothing
longest (s : ss) = Just (snd (foldl' pick (length s, s) ss))

-- | Keep the current best string unless the new one is strictly longer.
pick :: (Int, String) -> String -> (Int, String)
pick best@(n, _) t
  | m > n = (m, t)
  | otherwise = best
  where
    m = length t
