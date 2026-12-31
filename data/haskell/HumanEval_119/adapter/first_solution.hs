module Solution (matchParens) where

import Data.List (permutations)

-- | You are given a list of two strings, both of which consist only of open
-- parentheses @\'(\'@ and close parentheses @\')\'@.
--
-- Your job is to check whether it is possible to concatenate the two strings
-- in some order so that the resulting string is good.
--
-- A string is good if and only if all of its parentheses are balanced.
-- For example, the string @"(())()"@ is good, while the string @"())"@ is not.
--
-- Return @"Yes"@ if there is a way to make a good string, and @"No"@ otherwise.
--
-- Examples:
--
-- >>> matchParens ["()(", ")"]
-- "Yes"
--
-- >>> matchParens [")", ")"]
-- "No"
matchParens :: [String] -> String
matchParens strs
  | any (isGood . concat) (permutations strs) = "Yes"
  | otherwise = "No"

-- | Check that all parentheses in the string are balanced.
isGood :: String -> Bool
isGood = go 0
  where
    go :: Int -> String -> Bool
    go depth [] = depth == 0
    go depth (c : cs)
      | c == '(' = go (depth + 1) cs
      | depth == 0 = False
      | otherwise = go (depth - 1) cs
