check :: Int -> [[Int]] -> Int -> [(Int, Int)] -> IO ()
check c rows x expected = do
  let result = getRow rows x
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
