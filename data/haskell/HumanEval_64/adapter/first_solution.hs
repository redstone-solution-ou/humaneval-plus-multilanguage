module Solution (vowelsCount) where

-- | Take a string representing a word and return the number of vowels in it.
--
-- Vowels in this case are \'a\', \'e\', \'i\', \'o\', \'u\', in lower or upper
-- case. Here, \'y\' (or \'Y\') is also a vowel, but only when it is at the end
-- of the given word.
--
-- Examples:
--
-- >>> vowelsCount "abcde"
-- 2
-- >>> vowelsCount "ACEDY"
-- 3
vowelsCount :: String -> Int
vowelsCount s = length (filter isVowel s) + finalY
  where
    finalY
      | not (null s) && last s `elem` "yY" = 1
      | otherwise = 0

isVowel :: Char -> Bool
isVowel c = c `elem` "aeiouAEIOU"
