module Solution (Value (..), compareOne) where

import Data.Char (digitToInt, isDigit, isSpace)

-- | A real number, given as an integer, as a floating-point number,
-- or as text.
data Value
  = IntValue Integer
  | FloatValue Double
  | StrValue String
  deriving (Eq, Show)

-- | Compare two real numbers and return the larger one, unchanged, in the
-- representation (constructor) in which it was given.
-- Return 'Nothing' if the two numbers are equal.
--
-- The numbers are compared by their values as 'Double's, whatever their
-- representations are.
--
-- Note: if a real number is represented as a string, its decimal mark
-- might be @.@ or @,@.
--
-- >>> compareOne (IntValue 1) (FloatValue 2.5)
-- Just (FloatValue 2.5)
--
-- >>> compareOne (IntValue 1) (StrValue "2,3")
-- Just (StrValue "2,3")
--
-- >>> compareOne (StrValue "5,1") (StrValue "6")
-- Just (StrValue "6")
--
-- >>> compareOne (StrValue "1") (IntValue 1)
-- Nothing
compareOne :: Value -> Value -> Maybe Value
compareOne a b
  | x == y = Nothing
  | x > y = Just a
  | otherwise = Just b
  where
    x = toDouble a
    y = toDouble b

-- | The value as the nearest 'Double'.
toDouble :: Value -> Double
toDouble (IntValue n) = fromRational (toRational n)
toDouble (FloatValue d) = d
toDouble (StrValue s) = parseReal s

-- | Parse an optionally signed decimal number, with @.@ or @,@ as the
-- decimal mark and an optional exponent.
parseReal :: String -> Double
parseReal s = case dropWhile isSpace s of
  '-' : rest -> negate (parseUnsigned rest)
  '+' : rest -> parseUnsigned rest
  rest -> parseUnsigned rest

parseUnsigned :: String -> Double
parseUnsigned s =
  fromRational (fromInteger (digitsToInteger (whole ++ frac)) * 10 ^^ (expo - length frac))
  where
    (whole, afterWhole) = span isDigit s
    (frac, afterFrac) = case afterWhole of
      c : cs | c == '.' || c == ',' -> span isDigit cs
      _ -> ("", afterWhole)
    expo = case afterFrac of
      c : cs | c == 'e' || c == 'E' -> parseExponent cs
      _ -> 0

parseExponent :: String -> Int
parseExponent s = case s of
  '-' : rest -> negate (number rest)
  '+' : rest -> number rest
  _ -> number s
  where
    number = fromInteger . digitsToInteger . takeWhile isDigit

digitsToInteger :: String -> Integer
digitsToInteger = foldl (\n d -> n * 10 + toInteger (digitToInt d)) 0
