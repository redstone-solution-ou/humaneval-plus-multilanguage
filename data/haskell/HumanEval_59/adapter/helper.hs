check :: Int -> Int -> Int -> IO ()
check c n expected = do
  let result = largestPrimeFactor n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
