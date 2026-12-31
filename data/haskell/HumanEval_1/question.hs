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
separateParenGroups parenString = error "not implemented"
