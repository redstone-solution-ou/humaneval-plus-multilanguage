module Solution (cycpatternCheck) where

import Data.List (inits, isInfixOf, tails)

-- | You are given two words. Return 'True' if the second word, or any of its
-- rotations, is a substring of the first word, and 'False' otherwise.
--
-- >>> cycpatternCheck "abcd" "abd"
-- False
--
-- >>> cycpatternCheck "hello" "ell"
-- True
--
-- >>> cycpatternCheck "whassup" "psus"
-- False
--
-- >>> cycpatternCheck "abab" "baa"
-- True
--
-- >>> cycpatternCheck "efef" "eeff"
-- False
--
-- >>> cycpatternCheck "himenss" "simen"
-- True
cycpatternCheck :: String -> String -> Bool
cycpatternCheck a b = any (`isInfixOf` a) (rotations b)

-- | All the rotations of a word, starting with the word itself.
rotations :: String -> [String]
rotations w = zipWith (++) (tails w) (inits w)
