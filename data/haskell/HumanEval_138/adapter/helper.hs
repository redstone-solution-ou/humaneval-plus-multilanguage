check :: Int -> Int -> Bool -> IO ()
check c n expected = do
  let result = isEqualToSumEven n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
