module Solution (oddCollatz) where

import Data.List (sort)

-- | Given a positive integer @n@, return the odd numbers of its Collatz
-- sequence, sorted in increasing order.
--
-- The Collatz conjecture is a conjecture in mathematics that concerns a
-- sequence defined as follows: start with any positive integer @n@. Then each
-- term is obtained from the previous term as follows: if the previous term is
-- even, the next term is one half of the previous term. If the previous term
-- is odd, the next term is 3 times the previous term plus 1. The conjecture is
-- that no matter what the value of @n@ is, the sequence will always reach 1.
--
-- Notes:
--
-- 1. The Collatz sequence of 1 is @[1]@: a sequence ends when it reaches 1.
-- 2. The returned list is sorted in increasing order.
--
-- The Collatz sequence for 5 is @[5, 16, 8, 4, 2, 1]@, so its odd numbers are
-- only 1 and 5:
--
-- >>> oddCollatz 5
-- [1,5]
oddCollatz :: Integer -> [Integer]
oddCollatz n = sort (filter odd (collatz n))

-- | The Collatz sequence from a positive integer down to 1.
collatz :: Integer -> [Integer]
collatz n = takeWhile (/= 1) (iterate step n) ++ [1]

-- | The next term of a Collatz sequence.
step :: Integer -> Integer
step k
  | even k = k `div` 2
  | otherwise = 3 * k + 1
