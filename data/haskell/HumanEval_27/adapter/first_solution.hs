module Solution (flipCase) where

import Data.Char (GeneralCategory (..), generalCategory, isLowerCase, isUpperCase)
import qualified Data.Text as T

-- | For a given string, flip lowercase characters to uppercase and uppercase
-- to lowercase.
--
-- The string may contain non-ASCII text. A character is a Unicode code point
-- (a 'Char'), not a byte or a UTF-16 unit. Characters that are neither
-- lowercase nor uppercase (including titlecase letters) stay unchanged.
--
-- The full Unicode case mappings apply, so one character can become several:
-- @\'ß\'@ becomes @\"SS\"@. An uppercase sigma @\'Σ\'@ becomes the final form
-- @\'ς\'@ at the end of a word, and @\'σ\'@ elsewhere (the Unicode
-- Final_Sigma rule, applied to the input string).
--
-- >>> flipCase "Hello"
-- "hELLO"
flipCase :: String -> String
flipCase string = go [] string
  where
    -- The first argument holds the characters already seen, nearest first.
    go _ [] = []
    go before (c : after) = flipChar before c after ++ go (c : before) after

-- | Flip one character, given the reversed text before it and the text after it.
flipChar :: String -> Char -> String -> String
flipChar before c after
  | c == '\x03A3' = if isFinalSigma before after then "\x03C2" else "\x03C3"
  | isUpperCase c = mapWith T.toLower
  | isLowerCase c = mapWith T.toUpper
  | otherwise = [c]
  where
    mapWith f = T.unpack (f (T.singleton c))

-- | The Final_Sigma condition: a cased letter comes before, and none after,
-- when the case-ignorable characters are skipped.
isFinalSigma :: String -> String -> Bool
isFinalSigma before after = nextIsCased before && not (nextIsCased after)
  where
    nextIsCased s = case dropWhile isCaseIgnorable s of
      (x : _) -> isCased x
      [] -> False

isCased :: Char -> Bool
isCased c =
  isLowerCase c || isUpperCase c || generalCategory c == TitlecaseLetter

isCaseIgnorable :: Char -> Bool
isCaseIgnorable c =
  generalCategory c
    `elem` [NonSpacingMark, EnclosingMark, Format, ModifierLetter, ModifierSymbol]
    || c `elem` wordMiddle
  where
    -- Word_Break = MidLetter, MidNumLet or Single_Quote
    wordMiddle =
      [ '\x0027', '\x002E', '\x003A', '\x00B7', '\x0387', '\x055F'
      , '\x05F4', '\x2018', '\x2019', '\x2024', '\x2027', '\xFE13'
      , '\xFE52', '\xFE55', '\xFF07', '\xFF0E', '\xFF1A'
      ]
