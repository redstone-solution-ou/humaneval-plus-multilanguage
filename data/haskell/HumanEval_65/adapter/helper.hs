check :: Int -> Integer -> Integer -> String -> IO ()
check c x shift expected = do
  let result = circularShift x shift
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
