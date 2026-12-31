module Solution (sameChars) where

-- | Check if two words have the same characters, ignoring how many times
-- each character occurs and in which order.
--
-- >>> sameChars "eabcdzzzz" "dddzzzzzzzddeddabc"
-- True
-- >>> sameChars "abcd" "dddddddabc"
-- True
-- >>> sameChars "dddddddabc" "abcd"
-- True
-- >>> sameChars "eabcd" "dddddddabc"
-- False
-- >>> sameChars "abcd" "dddddddabce"
-- False
-- >>> sameChars "eabcdzzzz" "dddzzzzzzzddddabc"
-- False
sameChars :: String -> String -> Bool
sameChars s0 s1 = error "not implemented"
