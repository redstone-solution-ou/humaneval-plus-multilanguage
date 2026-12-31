module Solution (Number (..), anyInt) where

-- | A number that is either an integer or a floating-point number.
data Number
  = IntNum Integer
  | FloatNum Double
  deriving (Eq, Show)

-- | Takes three numbers. Returns 'True' if one of the numbers is equal to the
-- sum of the other two, and all the numbers are integers. Returns 'False' in
-- any other case.
--
-- Only an 'IntNum' counts as an integer: a 'FloatNum' never does, even when
-- its value is whole, as in @FloatNum 3.0@.
--
-- Examples:
--
-- >>> anyInt (IntNum 5) (IntNum 2) (IntNum 7)
-- True
--
-- >>> anyInt (IntNum 3) (IntNum 2) (IntNum 2)
-- False
--
-- >>> anyInt (IntNum 3) (IntNum (-2)) (IntNum 1)
-- True
--
-- >>> anyInt (FloatNum 3.6) (FloatNum (-2.2)) (IntNum 2)
-- False
anyInt :: Number -> Number -> Number -> Bool
anyInt (IntNum x) (IntNum y) (IntNum z) =
  x + y == z || x + z == y || y + z == x
anyInt _ _ _ = False
