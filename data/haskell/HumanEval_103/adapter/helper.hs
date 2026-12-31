check :: Int -> Int -> Int -> Either Int String -> IO ()
check c n m expected = do
  let result = roundedAvg n m
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
