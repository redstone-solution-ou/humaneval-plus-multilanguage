module Solution (triplesSumToZero) where

import Data.List (tails)

-- | 'triplesSumToZero' takes a list of integers as an input.
-- It returns 'True' if there are three distinct elements in the list
-- (elements at three different positions) that sum to zero, and 'False'
-- otherwise.
--
-- >>> triplesSumToZero [1, 3, 5, 0]
-- False
-- >>> triplesSumToZero [1, 3, -2, 1]
-- True
-- >>> triplesSumToZero [1, 2, 3, 7]
-- False
-- >>> triplesSumToZero [2, 4, -5, 3, 9, 7]
-- True
-- >>> triplesSumToZero [1]
-- False
triplesSumToZero :: [Int] -> Bool
triplesSumToZero xs =
  or
    [ x + y + z == 0
    | (x : ys) <- tails xs
    , (y : zs) <- tails ys
    , z <- zs
    ]
