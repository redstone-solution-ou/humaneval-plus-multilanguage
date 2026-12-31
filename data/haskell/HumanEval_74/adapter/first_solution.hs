module Solution (totalMatch) where

-- | Given two lists of strings, return the list whose strings have the
-- smaller total number of characters.
--
-- If both lists have the same total number of characters, return the first
-- list.
--
-- A character is a Unicode code point (one 'Char'), not a byte or a UTF-16
-- unit.
--
-- Examples:
--
-- >>> totalMatch [] []
-- []
--
-- >>> totalMatch ["hi", "admin"] ["hI", "Hi"]
-- ["hI","Hi"]
--
-- >>> totalMatch ["hi", "admin"] ["hi", "hi", "admin", "project"]
-- ["hi","admin"]
--
-- >>> totalMatch ["hi", "admin"] ["hI", "hi", "hi"]
-- ["hI","hi","hi"]
--
-- >>> totalMatch ["4"] ["1", "2", "3", "4", "5"]
-- ["4"]
totalMatch :: [String] -> [String] -> [String]
totalMatch xs ys
  | totalChars xs <= totalChars ys = xs
  | otherwise = ys

-- | The total number of characters in all the strings of a list.
totalChars :: [String] -> Int
totalChars = sum . map length
