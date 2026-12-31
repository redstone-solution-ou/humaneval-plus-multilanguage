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
getMaxTriples n = error "not implemented"
