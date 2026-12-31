check :: Int -> Int -> Int -> IO ()
check c n expected = do
  let result = carRaceCollision n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
