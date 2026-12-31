check :: Int -> String -> Int -> [String] -> IO ()
check c s n expected = do
  let result = selectWords s n
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
