module Solution (prodSigns) where

-- | Return the sum of the magnitudes of the integers in the list, multiplied
-- by the product of the signs of all its elements, where each sign is
-- represented by 1, -1 or 0.
--
-- Return 'Nothing' for an empty list.
--
-- Examples:
--
-- >>> prodSigns [1, 2, 2, -4]
-- Just (-9)
--
-- >>> prodSigns [0, 1]
-- Just 0
--
-- >>> prodSigns []
-- Nothing
prodSigns :: [Int] -> Maybe Int
prodSigns [] = Nothing
prodSigns xs = Just (sum (map abs xs) * product (map signum xs))
