module Solution (findMax) where

import Data.List (sortOn)
import Data.Ord (Down (..))
import qualified Data.Set as Set

-- | Given a list of different words, return the word with the maximum number
-- of unique characters. If several words have the maximum number of unique
-- characters, return the one that comes first in lexicographical order.
--
-- >>> findMax ["name", "of", "string"]
-- "string"
--
-- >>> findMax ["name", "enam", "game"]
-- "enam"
--
-- >>> findMax ["aaaaaaa", "bb", "cc"]
-- "aaaaaaa"
findMax :: [String] -> String
findMax ws =
  case sortOn (\w -> (Down (uniqueChars w), w)) ws of
    [] -> ""
    (best : _) -> best

-- | The number of distinct characters in a word.
uniqueChars :: String -> Int
uniqueChars = Set.size . Set.fromList
