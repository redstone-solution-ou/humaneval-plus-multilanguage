check :: Int -> [Int] -> Int -> IO ()
check c xs expected = do
  let result = smallestChange xs
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
