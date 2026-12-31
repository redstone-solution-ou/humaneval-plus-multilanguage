-- | Compare two doubles with a small tolerance.
close :: Double -> Double -> Bool
close r e = r == e || abs (r - e) <= 1e-06 + 1e-7 * abs e

-- | Check one case, with the given comparison of a result item and an expected item.
check :: (Ord a, Show a) => Int -> (a -> a -> Bool) -> [a] -> [a] -> IO ()
check c same xs expected = do
  let result = unique xs
      ok = length result == length expected && and (zipWith same result expected)
  unless ok $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
