check :: Int -> Int -> Integer -> IO ()
check c n expected = do
  let result = fib4 n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
