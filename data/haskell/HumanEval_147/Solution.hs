module Solution (getMaxTriples) where

-- | You are given a positive integer @n@. Consider the sequence @a@ of length
-- @n@ where, for each @i@ (1 ≤ i ≤ n), @a_i = i * i - i + 1@.
--
-- Return the number of triples @(a_i, a_j, a_k)@ with @i < j < k@ such that
-- @a_i + a_j + a_k@ is a multiple of 3.
--
-- Example:
--
-- >>> getMaxTriples 5
-- 1
--
-- Explanation: the sequence is @[1, 3, 7, 13, 21]@, and the only valid triple
-- is @(1, 7, 13)@.
getMaxTriples :: Int -> Int
getMaxTriples n = choose3 zeros + choose3 ones
  where
    -- a_i is 0 modulo 3 when i is 2 modulo 3, and 1 modulo 3 otherwise, so
    -- the three elements of a valid triple have the same residue.
    zeros = (n + 1) `div` 3
    ones = n - zeros

-- | The number of ways to choose 3 items out of @m@.
choose3 :: Int -> Int
choose3 m = m * (m - 1) * (m - 2) `div` 6
