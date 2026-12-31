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
parseNestedParens parens = map maxDepth (words parens)

-- | The deepest level of nesting in a single group.
maxDepth :: String -> Int
maxDepth = maximum . scanl step 0
  where
    step depth '(' = depth + 1
    step depth ')' = depth - 1
    step depth _   = depth
