check :: Int -> String -> String -> IO ()
check c numbers expected = do
  let result = sortNumbers numbers
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
