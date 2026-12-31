module Solution (isHappy) where

-- | Check whether a string is happy.
--
-- A string is happy if its length is at least 3 and every 3 consecutive
-- letters are distinct.
--
-- For example:
--
-- >>> isHappy "a"
-- False
-- >>> isHappy "aa"
-- False
-- >>> isHappy "abcd"
-- True
-- >>> isHappy "aabb"
-- False
-- >>> isHappy "adb"
-- True
-- >>> isHappy "xyy"
-- False
isHappy :: String -> Bool
isHappy s = not (null triples) && all distinct triples
  where
    triples = zip3 s (drop 1 s) (drop 2 s)
    distinct (a, b, c) = a /= b && b /= c && a /= c
