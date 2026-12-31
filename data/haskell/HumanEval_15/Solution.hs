module Solution (stringSequence) where

-- | Return a string containing the space-delimited numbers from 0 up to @n@,
-- inclusive.
--
-- >>> stringSequence 0
-- "0"
--
-- >>> stringSequence 5
-- "0 1 2 3 4 5"
stringSequence :: Int -> String
stringSequence n = unwords (map show [0 .. n])
