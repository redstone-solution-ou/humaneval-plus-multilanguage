check :: Int -> [Int] -> Int -> [Int] -> IO ()
check c arr k expected = do
  let result = Solution.maximum arr k
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
