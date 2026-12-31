module Solution (makePalindrome) where

-- | Test whether the given string is a palindrome.
isPalindrome :: String -> Bool
isPalindrome s = s == reverse s

-- | Find the shortest palindrome that begins with the supplied string.
--
-- The idea of the algorithm is simple:
--
-- * Find the longest suffix of the supplied string that is a palindrome.
-- * Append to the end of the string the reverse of the prefix that comes
--   before the palindromic suffix.
--
-- >>> makePalindrome ""
-- ""
-- >>> makePalindrome "cat"
-- "catac"
-- >>> makePalindrome "cata"
-- "catac"
makePalindrome :: String -> String
makePalindrome string = error "not implemented"
