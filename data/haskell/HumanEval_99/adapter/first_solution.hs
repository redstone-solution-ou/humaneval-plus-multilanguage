module Solution (closestInteger) where

import Data.Char (digitToInt, isDigit, isSpace)
import Data.Ratio (denominator)

-- | Take a string representing a number and return the closest integer to it.
-- If the number is equidistant from two integers, round it away from zero.
--
-- Examples:
--
-- >>> closestInteger "10"
-- 10
-- >>> closestInteger "15.3"
-- 15
--
-- Note:
--
-- Rounding away from zero means that if the given number is equidistant
-- from two integers, the one you should return is the one that is the
-- farthest from zero. For example @closestInteger "14.5"@ should
-- return @15@ and @closestInteger "-14.5"@ should return @-15@.
--
-- The number has the precision of a 'Double': when it is too large to be
-- represented exactly, the result is the integer value of the nearest
-- 'Double'.
closestInteger :: String -> Integer
closestInteger value
  | not isTie = round number
  | number > 0 = ceiling number
  | otherwise = floor number
  where
    exact = parseNumber value
    isTie = denominator exact == 2
    number = fromRational exact :: Double

-- | Parse a decimal number, with an optional sign, fraction and exponent.
parseNumber :: String -> Rational
parseNumber text = signed parseUnsigned (filter (not . isSpace) text)

-- | Apply a parser to the text after an optional sign.
signed :: Num a => (String -> a) -> String -> a
signed parse ('-' : rest) = negate (parse rest)
signed parse ('+' : rest) = parse rest
signed parse rest = parse rest

parseUnsigned :: String -> Rational
parseUnsigned text =
  fromInteger (parseDigits (whole ++ fraction))
    * 10 ^^ (power - toInteger (length fraction))
  where
    (mantissa, exponentPart) = break (`elem` "eE") text
    (whole, rest) = break (== '.') mantissa
    fraction = filter isDigit rest
    power = signed parseDigits (drop 1 exponentPart)

parseDigits :: String -> Integer
parseDigits = foldl step 0 . filter isDigit
  where
    step acc c = acc * 10 + toInteger (digitToInt c)
