check :: Int -> String -> Int -> Int -> IO ()
check c description total expected = do
  let result = fruitDistribution description total
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
