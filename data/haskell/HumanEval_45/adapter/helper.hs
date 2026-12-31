closeEnough :: Double -> Double -> Bool
closeEnough result expected =
  result == expected
    || (isNaN result && isNaN expected)
    || ( not (isInfinite result)
           && not (isInfinite expected)
           && abs (result - expected) <= 1e-06 + 1e-7 * abs expected
       )

check :: Int -> Double -> Double -> Double -> IO ()
check c a h expected = do
  let result = triangleArea a h
  unless (closeEnough result expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
