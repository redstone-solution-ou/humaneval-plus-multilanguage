module Solution (byLength) where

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
byLength arr = error "not implemented"
