check :: Int -> [Int] -> Maybe Int -> IO ()
check c xs expected = do
  let result = nextSmallest xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
