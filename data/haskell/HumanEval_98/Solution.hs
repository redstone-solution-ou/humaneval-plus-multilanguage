module Solution (countUpper) where

-- | Count the uppercase vowels (@A@, @E@, @I@, @O@, @U@) that occur at even
-- (zero-based) indices of the given string.
--
-- Examples:
--
-- >>> countUpper "aBCdEf"
-- 1
-- >>> countUpper "abcdefg"
-- 0
-- >>> countUpper "dBBE"
-- 0
countUpper :: String -> Int
countUpper s = length (filter isUpperVowel (everyOther s))

isUpperVowel :: Char -> Bool
isUpperVowel c = c `elem` "AEIOU"

-- | The elements at even indices.
everyOther :: [a] -> [a]
everyOther (x : _ : rest) = x : everyOther rest
everyOther xs = xs
