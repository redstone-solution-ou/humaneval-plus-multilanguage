check :: Int -> String -> String -> IO ()
check c fileName expected = do
  let result = fileNameCheck fileName
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
