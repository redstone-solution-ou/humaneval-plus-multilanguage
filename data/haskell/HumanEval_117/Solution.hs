module Solution (selectWords) where

-- | Given a string @s@ and a natural number @n@, return the list of all words
-- of @s@ that contain exactly @n@ consonants, in the order in which they
-- appear in @s@.
--
-- If the string @s@ is empty, the result is the empty list.
--
-- Note: you may assume that the input string contains only letters and spaces.
--
-- Examples:
--
-- >>> selectWords "Mary had a little lamb" 4
-- ["little"]
--
-- >>> selectWords "Mary had a little lamb" 3
-- ["Mary","lamb"]
--
-- >>> selectWords "simple white space" 2
-- []
--
-- >>> selectWords "Hello world" 4
-- ["world"]
--
-- >>> selectWords "Uncle sam" 3
-- ["Uncle"]
selectWords :: String -> Int -> [String]
selectWords s n = filter ((== n) . countConsonants) (words s)

-- | The number of characters of a word that are not vowels.
countConsonants :: String -> Int
countConsonants = length . filter (`notElem` "aeiouAEIOU")
