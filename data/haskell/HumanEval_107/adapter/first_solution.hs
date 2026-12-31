module Solution (evenOddPalindrome) where

import Data.List (partition)

-- | Given a positive integer @n@, return a pair with the number of even and
-- the number of odd integer palindromes that fall within the range @[1..n]@
-- (inclusive), in that order.
--
-- Example 1:
--
-- >>> evenOddPalindrome 3
-- (1,2)
--
-- The integer palindromes are 1, 2, 3. One of them is even, and two of them
-- are odd.
--
-- Example 2:
--
-- >>> evenOddPalindrome 12
-- (4,6)
--
-- The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
-- even, and six of them are odd.
--
-- Notes:
--
-- 1. @1 <= n <= 10^3@
-- 2. The returned pair has the number of even and odd integer palindromes
--    respectively.
evenOddPalindrome :: Int -> (Int, Int)
evenOddPalindrome n = (length evens, length odds)
  where
    (evens, odds) = partition even (filter isPalindrome [1 .. n])

-- | Whether the decimal representation of a number reads the same both ways.
isPalindrome :: Int -> Bool
isPalindrome k = digits == reverse digits
  where
    digits = show k
