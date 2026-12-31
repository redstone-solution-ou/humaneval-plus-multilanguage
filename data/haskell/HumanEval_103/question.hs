module Solution (roundedAvg) where

-- | You are given two positive integers @n@ and @m@, and your task is to
-- compute the average of the integers from @n@ through @m@ (including @n@
-- and @m@).
--
-- Round the answer to the nearest integer (a tie goes to the even integer)
-- and convert that to binary, as a string with the prefix @0b@, in a 'Right'.
-- If @n@ is greater than @m@, return @Left (-1)@.
--
-- Examples:
--
-- >>> roundedAvg 1 5
-- Right "0b11"
-- >>> roundedAvg 7 5
-- Left (-1)
-- >>> roundedAvg 10 20
-- Right "0b1111"
-- >>> roundedAvg 20 33
-- Right "0b11010"
roundedAvg :: Int -> Int -> Either Int String
roundedAvg n m = error "not implemented"
