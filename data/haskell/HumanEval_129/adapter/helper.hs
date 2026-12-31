check :: Int -> [[Int]] -> Int -> [Int] -> IO ()
check c grid k expected = do
  let result = minPath grid k
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
