module Solution (separateParenGroups) where

-- | The input is a string containing multiple groups of nested parentheses.
-- Separate those groups into separate strings and return the list of those.
--
-- Separate groups are balanced (each open parenthesis is properly closed)
-- and not nested within each other. Ignore any spaces in the input string.
--
-- >>> separateParenGroups "( ) (( )) (( )( ))"
-- ["()","(())","(()())"]
separateParenGroups :: String -> [String]
separateParenGroups parenString = go 0 "" (filter (`elem` "()") parenString)
  where
    -- depth: the number of open parentheses; acc: the current group, reversed.
    go :: Int -> String -> String -> [String]
    go _ _ [] = []
    go depth acc (c : cs)
      | depth' == 0 = reverse acc' : go 0 "" cs
      | otherwise = go depth' acc' cs
      where
        acc' = c : acc
        depth' = if c == '(' then depth + 1 else depth - 1
