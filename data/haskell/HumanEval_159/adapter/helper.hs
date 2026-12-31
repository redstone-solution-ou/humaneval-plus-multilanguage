check :: Int -> Int -> Int -> Int -> (Int, Int) -> IO ()
check c number need remaining expected = do
  let result = eat number need remaining
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
