check :: Int -> String -> [String] -> String -> IO ()
check c className extensions expected = do
  let result = strongestExtension className extensions
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
