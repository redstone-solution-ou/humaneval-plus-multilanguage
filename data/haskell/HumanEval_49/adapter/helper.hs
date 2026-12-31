check :: Int -> Int -> Int -> Int -> IO ()
check c n p expected = do
  let result = modp n p
  when (result /= expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
