module Solution (concatenate) where

-- | Concatenate a list of strings into a single string.
--
-- The strings may contain non-ASCII text. A character is a Unicode code
-- point (a 'Char'), not a byte or a UTF-16 unit.
--
-- >>> concatenate []
-- ""
-- >>> concatenate ["a", "b", "c"]
-- "abc"
concatenate :: [String] -> String
concatenate strings = error "not implemented"
