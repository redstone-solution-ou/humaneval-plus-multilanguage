module Solution (histogram) where

import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map

-- | Given a string of letters separated by spaces, return a map from the
-- letter with the most repetitions to its count.
-- If several letters have the same highest count, return all of them.
--
-- Each key of the result is a string that holds one letter. Only the space
-- character @' '@ separates letters, and empty pieces between spaces are
-- not letters.
--
-- The text can contain non-ASCII characters. A character is a Unicode code
-- point (a 'Char'), not a byte or a UTF-16 unit.
--
-- Examples:
--
-- >>> histogram "a b c"
-- fromList [("a",1),("b",1),("c",1)]
-- >>> histogram "a b b a"
-- fromList [("a",2),("b",2)]
-- >>> histogram "a b c a b"
-- fromList [("a",2),("b",2)]
-- >>> histogram "b b b b a"
-- fromList [("b",4)]
-- >>> histogram ""
-- fromList []
histogram :: String -> Map String Int
histogram test = Map.filter (== highest) counts
  where
    counts = Map.fromListWith (+) [(letter, 1) | letter <- splitSpaces test]
    highest = maximum (Map.elems counts)

-- | The non-empty pieces of a string between space characters.
splitSpaces :: String -> [String]
splitSpaces s =
  case dropWhile (== ' ') s of
    "" -> []
    s' ->
      let (piece, rest) = break (== ' ') s'
       in piece : splitSpaces rest
