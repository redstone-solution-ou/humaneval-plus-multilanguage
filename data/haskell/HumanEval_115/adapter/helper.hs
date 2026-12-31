check :: Int -> [[Int]] -> Int -> Int -> IO ()
check c grid capacity expected = do
  let result = maxFill grid capacity
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
