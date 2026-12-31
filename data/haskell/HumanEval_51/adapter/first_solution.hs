module Solution (removeVowels) where

-- | Return the given string without its vowels.
--
-- The vowels are @a@, @e@, @i@, @o@ and @u@, in lower case and in upper case.
-- All other characters are kept, in their original order.
--
-- >>> removeVowels ""
-- ""
-- >>> removeVowels "abcdef\nghijklm"
-- "bcdf\nghjklm"
-- >>> removeVowels "abcdef"
-- "bcdf"
-- >>> removeVowels "aaaaa"
-- ""
-- >>> removeVowels "aaBAA"
-- "B"
-- >>> removeVowels "zbcd"
-- "zbcd"
removeVowels :: String -> String
removeVowels text = filter (not . isVowel) text

isVowel :: Char -> Bool
isVowel c = c `elem` "aeiouAEIOU"
