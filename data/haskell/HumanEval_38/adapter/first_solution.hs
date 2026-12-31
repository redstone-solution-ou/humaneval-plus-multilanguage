module Solution (decodeCyclic) where

-- | Returns the encoded string, by cycling groups of three characters.
--
-- The string is split into groups of length 3, and each group is rotated
-- left by one character. A last group of fewer than 3 characters is
-- left unchanged.
encodeCyclic :: String -> String
encodeCyclic (a : b : c : rest) = b : c : a : encodeCyclic rest
encodeCyclic rest = rest

-- | Takes as input a string encoded with the 'encodeCyclic' function.
-- Returns the decoded string.
decodeCyclic :: String -> String
decodeCyclic (a : b : c : rest) = c : a : b : decodeCyclic rest
decodeCyclic rest = rest
