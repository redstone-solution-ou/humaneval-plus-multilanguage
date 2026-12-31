check :: Int -> Int -> [Integer] -> IO ()
check c n expected = do
  let result = f n
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
