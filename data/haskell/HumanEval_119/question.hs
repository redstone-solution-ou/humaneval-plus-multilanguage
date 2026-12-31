module Solution (matchParens) where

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
matchParens = error "not implemented"
