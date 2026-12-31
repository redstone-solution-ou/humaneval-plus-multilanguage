module Solution (sortNumbers) where

import Data.List (elemIndex, sortOn)

-- | The input is a space-delimited string of number words from @"zero"@ to
-- @"nine"@. Valid words are @"zero"@, @"one"@, @"two"@, @"three"@, @"four"@,
-- @"five"@, @"six"@, @"seven"@, @"eight"@ and @"nine"@.
--
-- Return the string with the numbers sorted from smallest to largest,
-- separated by single spaces.
--
-- >>> sortNumbers "three one five"
-- "one three five"
sortNumbers :: String -> String
sortNumbers numbers = unwords (sortOn (`elemIndex` numerals) (words numbers))

-- | The number words, each at the index of its value.
numerals :: [String]
numerals =
  [ "zero"
  , "one"
  , "two"
  , "three"
  , "four"
  , "five"
  , "six"
  , "seven"
  , "eight"
  , "nine"
  ]
