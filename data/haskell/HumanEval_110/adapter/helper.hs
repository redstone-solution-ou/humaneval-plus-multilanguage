check :: Int -> [Int] -> [Int] -> String -> IO ()
check c xs ys expected = do
  let result = exchange xs ys
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
