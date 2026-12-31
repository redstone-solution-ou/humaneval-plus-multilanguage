module Solution (getClosestVowel) where

-- | Given a word, find the vowel closest to its right end that stands
-- directly between two consonants (case sensitive).
--
-- Vowels at the beginning and at the end of the word do not count. Return the
-- empty string if no vowel meets the above condition.
--
-- You may assume that the given string contains English letters only.
--
-- Examples:
--
-- >>> getClosestVowel "yogurt"
-- "u"
-- >>> getClosestVowel "FULL"
-- "U"
-- >>> getClosestVowel "quick"
-- ""
-- >>> getClosestVowel "ab"
-- ""
getClosestVowel :: String -> String
getClosestVowel word = go (reverse word)
  where
    go (r : rest@(v : l : _))
      | isVowel v && not (isVowel r) && not (isVowel l) = [v]
      | otherwise = go rest
    go _ = ""

isVowel :: Char -> Bool
isVowel ch = ch `elem` "aeiouAEIOU"
