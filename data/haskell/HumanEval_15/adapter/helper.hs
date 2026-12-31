check :: Int -> Int -> String -> IO ()
check c n expected = do
  let result = stringSequence n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
