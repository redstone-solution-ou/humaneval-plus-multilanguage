check :: Int -> [String] -> String -> [String] -> IO ()
check c strings substring expected = do
  let result = filterBySubstring strings substring
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
