check :: Int -> [Double] -> Double -> IO ()
check c l expected = do
  let result = maxElement l
  unless (abs (result - expected) <= 1e-06 + 1e-7 * abs expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
