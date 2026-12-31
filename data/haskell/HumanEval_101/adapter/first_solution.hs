module Solution (wordsString) where

-- | Split a string of words separated by commas or spaces into the list of
-- its words, in order.
--
-- Any whitespace character counts as a space. Consecutive, leading and
-- trailing separators never produce empty words.
--
-- >>> wordsString "Hi, my name is John"
-- ["Hi","my","name","is","John"]
--
-- >>> wordsString "One, two, three, four, five, six"
-- ["One","two","three","four","five","six"]
wordsString :: String -> [String]
wordsString s = words (map commaToSpace s)

commaToSpace :: Char -> Char
commaToSpace ',' = ' '
commaToSpace c = c
