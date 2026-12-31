check :: Int -> Int -> Int -> Int -> IO ()
check c a b expected = do
  let result = greatestCommonDivisor a b
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
