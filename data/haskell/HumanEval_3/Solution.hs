module Solution (belowZero) where

-- | You're given a list of deposit and withdrawal operations on a bank account
-- that starts with zero balance. Your task is to detect if at any point the
-- balance of the account falls below zero, and in that case the function should
-- return 'True'. Otherwise it should return 'False'.
--
-- >>> belowZero [1, 2, 3]
-- False
-- >>> belowZero [1, 2, -4, 5]
-- True
belowZero :: [Int] -> Bool
belowZero operations = any (< 0) (scanl (+) 0 operations)
