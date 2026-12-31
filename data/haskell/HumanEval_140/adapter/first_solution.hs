module Solution (fixSpaces) where

-- | Given a string, replace all spaces in it with underscores, and if the
-- string has more than 2 consecutive spaces, replace that whole run of
-- consecutive spaces with a single @-@.
--
-- A character is a Unicode code point (a 'Char'), not a byte or a UTF-16
-- unit. The string can contain non-ASCII text. Only the space character
-- @' '@ (U+0020) counts as a space; every other character is kept as it is.
--
-- >>> fixSpaces "Example"
-- "Example"
--
-- >>> fixSpaces "Example 1"
-- "Example_1"
--
-- >>> fixSpaces " Example 2"
-- "_Example_2"
--
-- >>> fixSpaces " Example   3"
-- "_Example-3"
fixSpaces :: String -> String
fixSpaces text = case span (== ' ') text of
  ([], [])       -> []
  ([], c : rest) -> c : fixSpaces rest
  (spaces, rest) -> replaceRun (length spaces) ++ fixSpaces rest

-- | The replacement of a run of the given number of consecutive spaces.
replaceRun :: Int -> String
replaceRun n
  | n > 2     = "-"
  | otherwise = replicate n '_'
