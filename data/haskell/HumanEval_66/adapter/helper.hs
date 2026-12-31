check :: Int -> String -> Int -> IO ()
check c s expected = do
  let result = digitSum s
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
