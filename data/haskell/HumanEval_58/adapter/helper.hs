check :: Int -> [Int] -> [Int] -> [Int] -> IO ()
check c xs ys expected = do
  let result = common xs ys
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
