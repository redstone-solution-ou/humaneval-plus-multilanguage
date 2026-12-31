module Solution (isBored) where

import Data.Char (isSpace)
import Data.List (isPrefixOf)

-- | You'll be given a string of words, and your task is to count the number
-- of boredoms. A boredom is a sentence that starts with the word \"I\".
-- Sentences are delimited by \'.\', \'?\' or \'!\'.
--
-- For example:
--
-- >>> isBored "Hello world"
-- 0
-- >>> isBored "The sky is blue. The sun is shining. I love this weather"
-- 1
isBored :: String -> Int
isBored = length . filter ("I " `isPrefixOf`) . sentences

-- | Split a text at each delimiter, and drop the delimiter and the
-- whitespace that follows it.
sentences :: String -> [String]
sentences text =
  case break (`elem` ".?!") text of
    (sentence, []) -> [sentence]
    (sentence, _ : rest) -> sentence : sentences (dropWhile isSpace rest)
