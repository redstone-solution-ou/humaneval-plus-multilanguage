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
isNested brackets = length (filter (== ']') afterSecondOpen) >= 2
  where
    -- A subsequence is nested when it holds "[[]]": two opening brackets,
    -- then two closing brackets. The characters of a subsequence need not be
    -- adjacent in the string.
    afterSecondOpen = dropOpen (dropOpen brackets)
    dropOpen = drop 1 . dropWhile (/= '[')
