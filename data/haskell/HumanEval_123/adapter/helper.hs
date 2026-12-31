check :: Int -> Integer -> [Integer] -> IO ()
check c n expected = do
  let result = oddCollatz n
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
