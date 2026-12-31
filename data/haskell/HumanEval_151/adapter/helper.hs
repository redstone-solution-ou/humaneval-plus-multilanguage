check :: Int -> [Number] -> Int -> IO ()
check c lst expected = do
  let result = doubleTheDifference lst
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
