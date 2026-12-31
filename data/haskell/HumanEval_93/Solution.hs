module Solution (encode) where

import Data.Char (isUpper, toLower, toUpper)

-- | Encode a message by swapping the case of all its letters, and then
-- replacing every vowel with the letter that appears 2 places ahead of that
-- vowel in the English alphabet.
--
-- Assume that the message contains only letters and spaces. Spaces are left
-- unchanged.
--
-- Examples:
--
-- >>> encode "test"
-- "TGST"
--
-- >>> encode "This is a message"
-- "tHKS KS C MGSSCGG"
encode :: String -> String
encode message = map (shiftVowel . swapCase) message

-- | Swap the case of a letter, and keep any other character.
swapCase :: Char -> Char
swapCase c
  | isUpper c = toLower c
  | otherwise = toUpper c

-- | Replace a vowel with the letter 2 places ahead, and keep any other
-- character.
shiftVowel :: Char -> Char
shiftVowel c
  | c `elem` "aeiouAEIOU" = succ (succ c)
  | otherwise = c
