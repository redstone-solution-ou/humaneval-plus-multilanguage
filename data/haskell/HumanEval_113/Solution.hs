module Solution (oddCount) where

-- | Given a list of strings, where each string consists of only digits,
-- return a list of strings of the same length.
--
-- Each element @i@ of the output should be
-- @"the number of odd elements in the string i of the input."@
-- where every letter @i@ is replaced by the number of odd digits in the
-- @i@'th string of the input.
--
-- >>> oddCount ["1234567"]
-- ["the number of odd elements 4n the str4ng 4 of the 4nput."]
--
-- >>> oddCount ["3", "11111111"]
-- ["the number of odd elements 1n the str1ng 1 of the 1nput.","the number of odd elements 8n the str8ng 8 of the 8nput."]
oddCount :: [String] -> [String]
oddCount = map (describe . countOddDigits)

-- | The number of odd digits in a string of digits.
countOddDigits :: String -> Int
countOddDigits = length . filter (`elem` "13579")

-- | The template sentence with every letter @i@ replaced by the given count.
describe :: Int -> String
describe n = concatMap fill "the number of odd elements in the string i of the input."
  where
    fill 'i' = show n
    fill ch = [ch]
