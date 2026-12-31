module Solution (validDate) where

-- | Validate a date string: the result is 'True' if the date is valid,
-- and 'False' otherwise.
--
-- The date is valid if all of the following rules are satisfied:
--
-- 1. The date string is not empty.
-- 2. The number of days is not less than 1 or higher than 31 for months
--    1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
--    than 30 for months 4, 6, 9, 11. The number of days is not less than 1
--    or higher than 29 for month 2.
-- 3. The month is not less than 1 or higher than 12.
-- 4. The date is in the format mm-dd-yyyy.
--
-- Examples:
--
-- >>> validDate "03-11-2000"
-- True
--
-- >>> validDate "15-01-2012"
-- False
--
-- >>> validDate "04-0-2040"
-- False
--
-- >>> validDate "06-04-2020"
-- True
--
-- >>> validDate "06/04/2020"
-- False
validDate :: String -> Bool
validDate date = error "not implemented"
