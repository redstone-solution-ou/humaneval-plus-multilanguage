module Solution (validDate) where

import Data.Char (isDigit)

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
validDate date = case date of
  [m1, m2, '-', d1, d2, '-', y1, y2, y3, y4]
    | all isDigit [m1, m2, d1, d2, y1, y2, y3, y4] ->
        let month = read [m1, m2] :: Int
            day = read [d1, d2] :: Int
        in day >= 1 && day <= daysIn month
  _ -> False

-- | The highest day of a month, or 0 if the month does not exist.
daysIn :: Int -> Int
daysIn month
  | month < 1 || month > 12 = 0
  | month == 2 = 29
  | month `elem` [4, 6, 9, 11] = 30
  | otherwise = 31
