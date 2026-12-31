module Solution (wordsInSentence) where

-- | You are given a string representing a sentence. The sentence contains
-- some words separated by a space. Return a string that contains the words
-- from the original sentence whose lengths are prime numbers, separated by
-- a single space. The order of the words in the new string is the same as
-- in the original one.
--
-- Examples:
--
-- >>> wordsInSentence "This is a test"
-- "is"
--
-- >>> wordsInSentence "lets go for swimming"
-- "go for"
--
-- Constraints:
--
-- * @1 <= length sentence <= 100@
-- * the words of the sentence contain only letters
wordsInSentence :: String -> String
wordsInSentence sentence = unwords (filter (isPrime . length) (words sentence))

isPrime :: Int -> Bool
isPrime n = n >= 2 && all (\d -> n `mod` d /= 0) (takeWhile (\d -> d * d <= n) [2 ..])
