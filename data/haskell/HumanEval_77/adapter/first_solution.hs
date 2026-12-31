module Solution (isCube) where

-- | Determine whether an integer is the cube of some integer.
--
-- The argument may be negative, zero or positive, and it may be
-- arbitrarily large.
--
-- Note: you may assume the input is always valid.
--
-- Examples:
--
-- >>> isCube 1
-- True
-- >>> isCube 2
-- False
-- >>> isCube (-1)
-- True
-- >>> isCube 64
-- True
-- >>> isCube 0
-- True
-- >>> isCube 180
-- False
isCube :: Integer -> Bool
isCube a = cube (cubeRootFloor n) == n
  where
    n = abs a

cube :: Integer -> Integer
cube x = x * x * x

-- | The largest integer whose cube does not exceed the given
-- non-negative integer.
cubeRootFloor :: Integer -> Integer
cubeRootFloor n = search 0 (until (\h -> cube h > n) (* 2) 1)
  where
    -- Invariant: cube lo <= n < cube hi
    search :: Integer -> Integer -> Integer
    search lo hi
      | hi - lo <= 1 = lo
      | cube mid <= n = search mid hi
      | otherwise = search lo mid
      where
        mid = (lo + hi) `div` 2
