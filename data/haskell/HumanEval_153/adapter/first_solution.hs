module Solution (strongestExtension) where

import Data.Char (isLower, isUpper)
import Data.List (minimumBy)
import Data.Ord (Down (..), comparing)

-- | You will be given the name of a class and a list of extensions.
-- The extensions are to be used to load additional classes to the class.
-- The strength of an extension is as follows: let @cap@ be the number of
-- uppercase letters in the extension's name, and let @sm@ be the number of
-- lowercase letters in the extension's name; the strength is given by the
-- difference @cap - sm@.
--
-- Find the strongest extension and return a string in this format:
-- @ClassName.StrongestExtensionName@.
--
-- If there are two or more extensions with the same strength, choose the one
-- that comes first in the list. You may assume that the list of extensions is
-- not empty.
--
-- For example, if you are given @"Slices"@ as the class and the extensions
-- @["SErviNGSliCes", "Cheese", "StuFfed"]@, then you should return
-- @"Slices.SErviNGSliCes"@, since @"SErviNGSliCes"@ is the strongest extension
-- (its strength is -1).
--
-- >>> strongestExtension "my_class" ["AA", "Be", "CC"]
-- "my_class.AA"
strongestExtension :: String -> [String] -> String
strongestExtension className extensions = className ++ "." ++ strongest
  where
    -- minimumBy keeps the first of equal elements, unlike maximumBy.
    strongest = minimumBy (comparing (Down . strength)) extensions

-- | The number of uppercase letters minus the number of lowercase letters.
strength :: String -> Int
strength name = count isUpper - count isLower
  where
    count p = length (filter p name)
