check :: Int -> String -> String -> Int -> IO ()
check c string substring expected = do
  let result = howManyTimes string substring
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
