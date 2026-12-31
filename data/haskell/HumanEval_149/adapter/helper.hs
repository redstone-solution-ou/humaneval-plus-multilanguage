check :: Int -> [String] -> [String] -> IO ()
check c lst expected = do
  let result = sortedListSum lst
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
