check :: Int -> [Double] -> Double -> Bool -> IO ()
check c numbers threshold expected = do
  let result = hasCloseElements numbers threshold
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
