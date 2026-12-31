module Solution (byLength) where

import Data.List (sortBy)
import Data.Ord (comparing, Down (..))

-- | Given a list of integers, keep the integers that are between 1 and 9
-- inclusive, sort them in descending order, and replace each digit by its
-- corresponding name from
-- \"One\", \"Two\", \"Three\", \"Four\", \"Five\", \"Six\", \"Seven\", \"Eight\", \"Nine\".
--
-- For example, for the list @[2, 1, 1, 4, 5, 8, 2, 3]@:
--
-- * sorted: @[1, 1, 2, 2, 3, 4, 5, 8]@
-- * reversed: @[8, 5, 4, 3, 2, 2, 1, 1]@
--
-- >>> byLength [2, 1, 1, 4, 5, 8, 2, 3]
-- ["Eight","Five","Four","Three","Two","Two","One","One"]
--
-- If the list is empty, the result is the empty list:
--
-- >>> byLength []
-- []
--
-- Any number outside the range 1 to 9 is ignored:
--
-- >>> byLength [1, -1, 55]
-- ["One"]
byLength :: [Int] -> [String]
byLength arr = map digitName (sortBy (comparing Down) (filter isDigitValue arr))
  where
    isDigitValue n = n >= 1 && n <= 9

-- | The English name of a digit from 1 to 9.
digitName :: Int -> String
digitName n = case n of
  1 -> "One"
  2 -> "Two"
  3 -> "Three"
  4 -> "Four"
  5 -> "Five"
  6 -> "Six"
  7 -> "Seven"
  8 -> "Eight"
  9 -> "Nine"
  _ -> error ("digitName: not a digit from 1 to 9: " ++ show n)
