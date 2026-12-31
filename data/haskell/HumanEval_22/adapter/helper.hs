check :: Int -> [Value] -> [Integer] -> IO ()
check c values expected = do
  let result = filterIntegers values
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
