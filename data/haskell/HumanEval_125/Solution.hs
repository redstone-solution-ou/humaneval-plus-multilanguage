module Solution (SplitResult (..), splitWords) where

import Data.Char (isLowerCase, isSpace, ord)

-- | The result of 'splitWords'.
data SplitResult
  = -- | The words of the text, when it was split.
    Words [String]
  | -- | The number of lower-case letters with odd order in the alphabet,
    -- when the text has nothing to split on.
    OddCount Int
  deriving (Eq, Show)

-- | Given a string of words, return the list of words split on whitespace.
-- If no whitespace exists in the text, you should split on commas @\',\'@.
-- If no commas exist, you should return the number of lower-case letters
-- with odd order in the alphabet, where @\'a\'@ has order 0, @\'b\'@ has
-- order 1, ... and @\'z\'@ has order 25.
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
  | any (`elem` " \n\r\t") txt = Words (splitBlank txt)
  | ',' `elem` txt = Words (splitBlank (map commaToSpace txt))
  | otherwise = OddCount (length (filter hasOddOrder txt))
  where
    commaToSpace ch = if ch == ',' then ' ' else ch

-- | The runs of characters between whitespace: no word is empty.
splitBlank :: String -> [String]
splitBlank s =
  case dropWhile isBlank s of
    [] -> []
    rest -> let (word, more) = break isBlank rest in word : splitBlank more

-- | Whitespace, with the separators of Unicode.
isBlank :: Char -> Bool
isBlank ch = isSpace ch || ch `elem` "\28\29\30\31\133\8232\8233"

hasOddOrder :: Char -> Bool
hasOddOrder c = isLowerCase c && odd (ord c - ord 'a')
