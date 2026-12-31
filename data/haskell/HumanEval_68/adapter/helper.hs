check :: Int -> [Int] -> [Int] -> IO ()
check c nodes expected = do
  let result = pluck nodes
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
