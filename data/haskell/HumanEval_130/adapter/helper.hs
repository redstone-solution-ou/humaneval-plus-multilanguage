closeTo :: Double -> Double -> Bool
closeTo result expected =
  result == expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected

check :: Int -> Int -> [Double] -> IO ()
check c n expected = do
  let result = tri n
      ok = length result == length expected && and (zipWith closeTo result expected)
  unless ok $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
