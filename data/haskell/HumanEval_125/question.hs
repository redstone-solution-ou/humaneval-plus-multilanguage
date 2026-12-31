module Solution (SplitResult (..), splitWords) where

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
splitWords txt = error "not implemented"
