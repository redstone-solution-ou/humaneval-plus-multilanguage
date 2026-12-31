check :: Int -> [Int] -> [Int] -> IO ()
check c array expected = do
  let result = sortArray array
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
