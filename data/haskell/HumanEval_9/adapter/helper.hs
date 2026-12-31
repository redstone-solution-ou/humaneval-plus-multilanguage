check :: Int -> [Int] -> [Int] -> IO ()
check c numbers expected = do
  let result = rollingMax numbers
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": rollingMax " ++ show numbers
        ++ " returned " ++ show result
        ++ ", expected " ++ show expected
    exitFailure
