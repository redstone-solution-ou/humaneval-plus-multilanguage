module Solution (intToMiniRoman) where

-- | Given a positive integer, return its Roman numeral equivalent as a
-- lowercase string.
--
-- Restrictions: @1 <= number <= 1000@
--
-- Examples:
--
-- >>> intToMiniRoman 19
-- "xix"
-- >>> intToMiniRoman 152
-- "clii"
-- >>> intToMiniRoman 426
-- "cdxxvi"
intToMiniRoman :: Int -> String
intToMiniRoman number = go number numerals
  where
    go _ [] = ""
    go n rest@((value, symbol) : smaller)
      | n >= value = symbol ++ go (n - value) rest
      | otherwise = go n smaller

-- | Roman symbols with their values, in decreasing order.
numerals :: [(Int, String)]
numerals =
  [ (1000, "m")
  , (900, "cm")
  , (500, "d")
  , (400, "cd")
  , (100, "c")
  , (90, "xc")
  , (50, "l")
  , (40, "xl")
  , (10, "x")
  , (9, "ix")
  , (5, "v")
  , (4, "iv")
  , (1, "i")
  ]
