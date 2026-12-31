module Solution (countDistinctCharacters) where

import qualified Data.Set as Set
import qualified Data.Text as T

-- | Given a string, find out how many distinct characters (regardless of case)
-- it consists of.
--
-- A character is a Unicode code point (a 'Char'), not a byte or a UTF-16 unit.
-- The string may contain non-ASCII text. To ignore case, count the distinct
-- code points of the string after its conversion to lowercase with the full
-- Unicode case conversion (as @Data.Text.toLower@ does), in which one
-- character can become several: @\'\\304\'@ becomes @\"i\\775\"@.
--
-- >>> countDistinctCharacters "xyzXYZ"
-- 3
-- >>> countDistinctCharacters "Jerry"
-- 4
countDistinctCharacters :: String -> Int
countDistinctCharacters =
  Set.size . Set.fromList . T.unpack . T.toLower . T.pack
