check :: Int -> [Int] -> Bool -> IO ()
check c xs expected = do
  let result = triplesSumToZero xs
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
