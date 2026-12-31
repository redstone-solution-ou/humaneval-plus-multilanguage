module Solution (correctBracketing) where

-- | The input is a string of @\'<\'@ and @\'>\'@ characters.
-- Return 'True' if every opening bracket has a corresponding closing bracket.
--
-- >>> correctBracketing "<"
-- False
--
-- >>> correctBracketing "<>"
-- True
--
-- >>> correctBracketing "<<><>>"
-- True
--
-- >>> correctBracketing "><<>"
-- False
correctBracketing :: String -> Bool
correctBracketing brackets = go 0 brackets
  where
    go :: Int -> String -> Bool
    go depth [] = depth == 0
    go depth (c : cs)
      | c == '<' = go (depth + 1) cs
      | c == '>' = depth > 0 && go (depth - 1) cs
      | otherwise = go depth cs
