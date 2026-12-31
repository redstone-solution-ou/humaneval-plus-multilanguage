module Solution (encode) where

-- | Encode a message by swapping the case of all its letters, and then
-- replacing every vowel with the letter that appears 2 places ahead of that
-- vowel in the English alphabet.
--
-- Assume that the message contains only letters and spaces. Spaces are left
-- unchanged.
--
-- Examples:
--
-- >>> encode "test"
-- "TGST"
--
-- >>> encode "This is a message"
-- "tHKS KS C MGSSCGG"
encode :: String -> String
encode message = error "not implemented"
