module Solution (stringXor) where

-- | Given two strings @a@ and @b@ consisting only of the characters @\'1\'@
-- and @\'0\'@, perform a binary XOR on them, position by position, and return
-- the result as a string as well.
--
-- >>> stringXor "010" "110"
-- "100"
stringXor :: String -> String -> String
stringXor a b = zipWith xorChar a b

-- | XOR of two binary digits.
xorChar :: Char -> Char -> Char
xorChar x y
  | x == y = '0'
  | otherwise = '1'
