module Solution (decimalToBinary) where

import Numeric (showBin)

-- | Convert a non-negative number, given in decimal form, to binary format.
-- The result is a string in which each character represents a binary digit,
-- so each of these characters is @\'0\'@ or @\'1\'@.
--
-- There is an extra couple of characters @\"db\"@ at the beginning and at the
-- end of the string. The extra characters are there to help with the format.
--
-- Examples:
--
-- >>> decimalToBinary 15
-- "db1111db"
--
-- >>> decimalToBinary 32
-- "db100000db"
decimalToBinary :: Integer -> String
decimalToBinary n = "db" ++ showBin n "db"
