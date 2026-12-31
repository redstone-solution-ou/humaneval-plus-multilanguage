check :: Int -> [Integer] -> Integer -> IO ()
check c xs expected = do
  let result = sumSquares xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
