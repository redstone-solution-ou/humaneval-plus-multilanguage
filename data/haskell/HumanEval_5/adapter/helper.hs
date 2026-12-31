check :: Int -> [Int] -> Int -> [Int] -> IO ()
check c numbers delimiter expected = do
  let result = intersperse numbers delimiter
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
