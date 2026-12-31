check :: Int -> String -> Int -> IO ()
check c string expected = do
  let result = countDistinctCharacters string
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
