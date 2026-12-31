check :: Int -> [Int] -> [Int] -> IO ()
check c nums expected = do
  let result = orderByPoints nums
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
