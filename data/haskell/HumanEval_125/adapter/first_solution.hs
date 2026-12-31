module Solution (SplitResult (..), splitWords) where

import Data.Char (isAsciiLower, ord)

-- | The result of 'splitWords'.
data SplitResult
  = -- | The words of the text, when it was split.
    Words [String]
  | -- | The number of lower-case letters with odd order in the alphabet,
    -- when the text has nothing to split on.
    OddCount Int
  deriving (Eq, Show)

-- | Given a string of words, return the list of words split on whitespace
-- if the text contains a space. If it contains no space, split on commas
-- @\',\'@ instead (any other whitespace still separates words too). Empty
-- words are never part of the list.
--
-- If the text contains neither a space nor a comma, return the number of
-- lower-case letters with odd order in the alphabet, where @\'a\'@ has
-- order 0, @\'b\'@ has order 1, ... and @\'z\'@ has order 25.
--
-- Examples:
--
-- >>> splitWords "Hello world!"
-- Words ["Hello","world!"]
--
-- >>> splitWords "Hello,world!"
-- Words ["Hello","world!"]
--
-- >>> splitWords "abcdef"
-- OddCount 3
splitWords :: String -> SplitResult
splitWords txt
  | ' ' `elem` txt = Words (words txt)
  | ',' `elem` txt = Words (words (map commaToSpace txt))
  | otherwise = OddCount (length (filter hasOddOrder txt))

commaToSpace :: Char -> Char
commaToSpace ',' = ' '
commaToSpace c = c

hasOddOrder :: Char -> Bool
hasOddOrder c = isAsciiLower c && odd (ord c - ord 'a')
