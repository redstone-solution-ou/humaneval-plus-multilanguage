check :: Int -> String -> String -> IO ()
check c string expected = do
  let result = flipCase string
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
