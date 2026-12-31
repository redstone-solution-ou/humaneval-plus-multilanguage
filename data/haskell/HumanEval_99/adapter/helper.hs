check :: Int -> String -> Integer -> IO ()
check c value expected = do
  let result = closestInteger value
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
