check :: Int -> [Int] -> [String] -> IO ()
check c arr expected = do
  let result = byLength arr
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
