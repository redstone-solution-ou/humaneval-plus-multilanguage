check :: Int -> String -> String -> [String] -> IO ()
check c planet1 planet2 expected = do
  let result = bf planet1 planet2
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
