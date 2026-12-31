module Solution (filterBySubstring) where

import Data.List (isInfixOf)

-- | Keep only the strings that contain the given substring,
-- in their original order.
--
-- >>> filterBySubstring [] "a"
-- []
--
-- >>> filterBySubstring ["abc", "bacd", "cde", "array"] "a"
-- ["abc","bacd","array"]
filterBySubstring :: [String] -> String -> [String]
filterBySubstring strings substring = filter (substring `isInfixOf`) strings
