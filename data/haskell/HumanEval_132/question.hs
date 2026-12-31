module Solution (isNested) where

-- | Given a string that contains only square brackets, return 'True' if and
-- only if it has a valid subsequence of brackets in which at least one
-- bracket is nested.
--
-- >>> isNested "[[]]"
-- True
-- >>> isNested "[]]]]]]][[[[[]"
-- False
-- >>> isNested "[][]"
-- False
-- >>> isNested "[]"
-- False
-- >>> isNested "[[][]]"
-- True
-- >>> isNested "[[]][["
-- True
isNested :: String -> Bool
isNested brackets = error "not implemented"
