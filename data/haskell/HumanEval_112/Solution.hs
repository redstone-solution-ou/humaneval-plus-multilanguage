module Solution (reverseDelete) where

-- | Given two strings @s@ and @c@, delete all the characters in @s@ that are
-- equal to any character in @c@, then check whether the resulting string is a
-- palindrome.
--
-- A string is called a palindrome if it reads the same backward as forward.
--
-- Return a pair containing the resulting string and 'True' or 'False' for the
-- check.
--
-- Examples:
--
-- >>> reverseDelete "abcde" "ae"
-- ("bcd",False)
--
-- >>> reverseDelete "abcdef" "b"
-- ("acdef",False)
--
-- >>> reverseDelete "abcdedcba" "ab"
-- ("cdedc",True)
reverseDelete :: String -> String -> (String, Bool)
reverseDelete s c = (kept, kept == reverse kept)
  where
    kept = filter (`notElem` c) s
