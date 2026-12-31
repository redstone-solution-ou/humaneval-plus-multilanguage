close :: Double -> Double -> Bool
close result expected =
  result == expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected

check :: Int -> Double -> Double -> IO ()
check c number expected = do
  let result = truncateNumber number
  unless (close result expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
