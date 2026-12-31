module Solution (Value (..), filterIntegers) where

-- | A dynamically typed value.
data Value
  = NullValue
  | BoolValue Bool
  | IntValue Integer
  | DoubleValue Double
  | StringValue String
  | ListValue [Value]
  | DictValue [(Value, Value)]
  deriving (Eq, Show)

-- | Filter the given list of values, keeping only the integers.
--
-- Only the top-level 'IntValue' items count as integers: booleans are not
-- integers, and integers nested in lists or dictionaries are ignored.
-- The order of the integers is preserved.
--
-- >>> filterIntegers [StringValue "a", DoubleValue 3.14, IntValue 5]
-- [5]
-- >>> filterIntegers [IntValue 1, IntValue 2, IntValue 3, StringValue "abc", DictValue [], ListValue []]
-- [1,2,3]
filterIntegers :: [Value] -> [Integer]
filterIntegers values = [n | IntValue n <- values]
