check :: Int -> Int -> Int -> Int -> IO ()
check c x y expected = do
  let result = chooseNum x y
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
