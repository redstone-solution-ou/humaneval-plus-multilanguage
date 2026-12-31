module Solution (checkIfLastCharIsALetter) where

-- | Returns 'True' if the last character of the given string is an
-- alphabetical character (an ASCII letter, a-z or A-Z) and is not a part of
-- a word, and 'False' otherwise.
--
-- Note: a word is a group of characters separated by space.
--
-- Examples:
--
-- >>> checkIfLastCharIsALetter "apple pie"
-- False
--
-- >>> checkIfLastCharIsALetter "apple pi e"
-- True
--
-- >>> checkIfLastCharIsALetter "apple pi e "
-- False
--
-- >>> checkIfLastCharIsALetter ""
-- False
checkIfLastCharIsALetter :: String -> Bool
checkIfLastCharIsALetter txt = error "not implemented"
