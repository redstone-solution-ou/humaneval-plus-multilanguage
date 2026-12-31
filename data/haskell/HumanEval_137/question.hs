module Solution (Value (..), compareOne) where

-- | A real number, given as an integer, as a floating-point number,
-- or as text.
data Value
  = IntValue Integer
  | FloatValue Double
  | StrValue String
  deriving (Eq, Show)

-- | Compare two real numbers and return the larger one, unchanged, in the
-- representation (constructor) in which it was given.
-- Return 'Nothing' if the two numbers are equal.
--
-- The numbers are compared by their values as 'Double's, whatever their
-- representations are.
--
-- Note: if a real number is represented as a string, its decimal mark
-- might be @.@ or @,@.
--
-- >>> compareOne (IntValue 1) (FloatValue 2.5)
-- Just (FloatValue 2.5)
--
-- >>> compareOne (IntValue 1) (StrValue "2,3")
-- Just (StrValue "2,3")
--
-- >>> compareOne (StrValue "5,1") (StrValue "6")
-- Just (StrValue "6")
--
-- >>> compareOne (StrValue "1") (IntValue 1)
-- Nothing
compareOne :: Value -> Value -> Maybe Value
compareOne a b = error "not implemented"
