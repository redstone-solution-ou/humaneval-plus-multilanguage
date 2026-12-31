close :: Double -> Double -> Bool
close result expected =
  result == expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected

check :: Int -> [Double] -> [Double] -> IO ()
check c numbers expected = do
  let result = rescaleToUnit numbers
      ok = length result == length expected && and (zipWith close result expected)
  unless ok $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
