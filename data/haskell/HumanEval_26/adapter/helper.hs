check :: Int -> [Int] -> [Int] -> IO ()
check c numbers expected = do
  let result = removeDuplicates numbers
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
