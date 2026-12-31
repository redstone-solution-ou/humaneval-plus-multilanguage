check :: Int -> [Int] -> Int -> IO ()
check c lst expected = do
  let result = solution lst
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
