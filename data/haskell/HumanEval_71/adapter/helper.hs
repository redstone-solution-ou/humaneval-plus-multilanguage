check :: Int -> Double -> Double -> Double -> Double -> IO ()
check n a b c expected = do
  let result = triangleArea a b c
      ok = abs (result - expected) <= 1e-06 + 1e-7 * abs expected
  unless ok $ do
    hPutStrLn stderr $
      "case " ++ show n ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
