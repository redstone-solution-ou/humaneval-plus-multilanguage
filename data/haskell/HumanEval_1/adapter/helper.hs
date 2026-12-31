check :: Int -> String -> [String] -> IO ()
check c parenString expected = do
  let result = separateParenGroups parenString
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
