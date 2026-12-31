check :: Int -> [Int] -> [Int] -> [Int] -> IO ()
check c game guess expected = do
  let result = Solution.compare game guess
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
