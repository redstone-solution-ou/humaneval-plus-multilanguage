module Solution (fizzBuzz) where

-- | Return the number of times the digit 7 appears in the non-negative
-- integers less than @n@ which are divisible by 11 or 13.
--
-- >>> fizzBuzz 50
-- 0
-- >>> fizzBuzz 78
-- 2
-- >>> fizzBuzz 79
-- 3
fizzBuzz :: Int -> Int
fizzBuzz n =
  sum [countSevens i | i <- [0 .. n - 1], i `mod` 11 == 0 || i `mod` 13 == 0]

-- | Count the digits 7 in the decimal form of a non-negative integer.
countSevens :: Int -> Int
countSevens = go 0
  where
    go :: Int -> Int -> Int
    go acc 0 = acc
    go acc k =
      let (q, r) = k `quotRem` 10
          acc' = if r == 7 then acc + 1 else acc
       in acc' `seq` go acc' q
