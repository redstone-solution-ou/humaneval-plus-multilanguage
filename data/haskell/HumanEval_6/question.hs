module Solution (parseNestedParens) where

-- | The input is a string that holds multiple groups of nested parentheses,
-- separated by spaces. For each group, return the deepest level of nesting
-- of its parentheses.
--
-- For example, @(()())@ has a maximum of two levels of nesting, while
-- @((()))@ has three.
--
-- >>> parseNestedParens "(()()) ((())) () ((())()())"
-- [2,3,1,3]
parseNestedParens :: String -> [Int]
parseNestedParens parens = error "not implemented"
