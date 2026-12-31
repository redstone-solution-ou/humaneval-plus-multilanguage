check :: Int -> [Int] -> Bool -> IO ()
check c operations expected = do
  let result = belowZero operations
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
