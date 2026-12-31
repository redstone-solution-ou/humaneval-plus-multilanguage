check :: Int -> [Integer] -> Int -> IO ()
check c xs expected = do
  let result = countNums xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
