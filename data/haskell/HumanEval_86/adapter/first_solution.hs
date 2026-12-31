module Solution (antiShuffle) where

import Data.List (sort)

-- | Return an ordered version of a string.
--
-- In the ordered version, every word (words are separated by spaces) is
-- replaced by a new word whose characters are arranged in ascending order
-- of their character codes.
--
-- Note: the order of the words and the blank spaces of the sentence are kept.
--
-- Examples:
--
-- >>> antiShuffle "Hi"
-- "Hi"
-- >>> antiShuffle "hello"
-- "ehllo"
-- >>> antiShuffle "Hello World!!!"
-- "Hello !!!Wdlor"
antiShuffle :: String -> String
antiShuffle s =
  case break (== ' ') s of
    (word, [])       -> sort word
    (word, _ : rest) -> sort word ++ ' ' : antiShuffle rest
