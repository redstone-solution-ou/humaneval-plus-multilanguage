check :: Int -> [Int] -> [Int] -> IO ()
check c arr expected = do
  let result = sortArray arr
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
