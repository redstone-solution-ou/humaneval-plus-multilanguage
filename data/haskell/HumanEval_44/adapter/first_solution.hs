module Solution (changeBase) where

import Data.Char (intToDigit)
import Numeric (showIntAtBase)

-- | Change the numerical base of a non-negative number.
--
-- @changeBase x base@ is the string representation of @x@ in base @base@.
-- The base is at least 2 and less than 10.
--
-- >>> changeBase 8 3
-- "22"
-- >>> changeBase 8 2
-- "1000"
-- >>> changeBase 7 2
-- "111"
changeBase :: Int -> Int -> String
changeBase x base = showIntAtBase base intToDigit x ""
