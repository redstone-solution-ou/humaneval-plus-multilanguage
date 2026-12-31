module Solution (isBored) where

import Data.Char (isSpace)
import Data.List (dropWhileEnd, isPrefixOf)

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
isBored = length . filter ("I " `isPrefixOf`) . map strip . sentences

-- | Split a text at each delimiter, and drop the delimiter.
sentences :: String -> [String]
sentences text =
  case break (`elem` ".?!") text of
    (sentence, []) -> [sentence]
    (sentence, _ : rest) -> sentence : sentences rest

-- | Drop the whitespace at both ends of a sentence.
strip :: String -> String
strip = dropWhileEnd isBlank . dropWhile isBlank

-- | Whitespace, with the separators of Unicode.
isBlank :: Char -> Bool
isBlank ch = isSpace ch || ch `elem` "\28\29\30\31\133\8232\8233"
