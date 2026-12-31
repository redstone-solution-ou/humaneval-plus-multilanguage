close :: Double -> Double -> Bool
close result expected =
  result == expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected

check :: Int -> [Double] -> (Double, Double) -> IO ()
check c numbers expected = do
  let result = findClosestElements numbers
      matches = close (fst result) (fst expected) && close (snd result) (snd expected)
  unless matches $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
