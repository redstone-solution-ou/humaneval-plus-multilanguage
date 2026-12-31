check :: Int -> [Int] -> Int -> IO ()
check c xs expected = do
  let result = skjkasdkd xs
  when (result /= expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
