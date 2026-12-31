module Solution (largestSmallestIntegers) where

-- | Return a pair @(a, b)@, where @a@ is the largest of the negative integers
-- and @b@ is the smallest of the positive integers in a list.
-- If there are no negative or no positive integers, the corresponding
-- component is 'Nothing'.
--
-- Examples:
--
-- >>> largestSmallestIntegers [2, 4, 1, 3, 5, 7]
-- (Nothing,Just 1)
-- >>> largestSmallestIntegers []
-- (Nothing,Nothing)
-- >>> largestSmallestIntegers [0]
-- (Nothing,Nothing)
largestSmallestIntegers :: [Int] -> (Maybe Int, Maybe Int)
largestSmallestIntegers xs =
  ( safely maximum (filter (< 0) xs)
  , safely minimum (filter (> 0) xs)
  )

-- | Apply a function that needs a non-empty list, or return 'Nothing'.
safely :: ([Int] -> Int) -> [Int] -> Maybe Int
safely _ [] = Nothing
safely f ys = Just (f ys)
