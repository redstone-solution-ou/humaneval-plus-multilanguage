check :: Int -> [Int] -> Int -> Int -> IO ()
check c xs k expected = do
  let result = addElements xs k
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
