check :: Int -> String -> SplitResult -> IO ()
check c txt expected = do
  let result = splitWords txt
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
