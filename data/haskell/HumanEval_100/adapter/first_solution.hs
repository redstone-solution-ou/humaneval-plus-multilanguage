module Solution (makeAPile) where

-- | Given a positive integer @n@, make a pile of @n@ levels of stones.
--
-- The first level has @n@ stones.
-- The number of stones in the next level is:
--
--   * the next odd number if @n@ is odd.
--   * the next even number if @n@ is even.
--
-- Return the number of stones in each level as a list, where the element at
-- (zero-based) index @i@ is the number of stones in level @i + 1@.
--
-- Examples:
--
-- >>> makeAPile 3
-- [3,5,7]
makeAPile :: Int -> [Int]
makeAPile n = take n (iterate (+ 2) n)
