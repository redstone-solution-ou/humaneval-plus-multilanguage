module Solution (maximum) where

import Data.List (sort)
import Prelude hiding (maximum)

-- | Given a list @arr@ of integers and a non-negative integer @k@, return the
-- @k@ largest numbers of @arr@ as a list of length @k@, sorted in ascending
-- order.
--
-- Examples:
--
-- >>> maximum [-3, -4, 5] 3
-- [-4,-3,5]
--
-- >>> maximum [4, -4, 4] 2
-- [4,4]
--
-- >>> maximum [-3, 2, 1, 2, -1, -2, 1] 1
-- [2]
--
-- Notes:
--
-- 1. The length of the list is in the range @[1, 1000]@.
-- 2. The elements of the list are in the range @[-1000, 1000]@.
-- 3. @0 <= k <= length arr@
maximum :: [Int] -> Int -> [Int]
maximum arr k = drop (length arr - k) (sort arr)
