check :: Int -> [Double] -> Double -> IO ()
check c numbers expected = do
  let result = meanAbsoluteDeviation numbers
  unless (closeTo result expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

closeTo :: Double -> Double -> Bool
closeTo result expected =
  result == expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected
