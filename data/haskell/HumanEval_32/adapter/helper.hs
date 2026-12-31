evalAt :: [Double] -> Double -> Double
evalAt xs x = foldl (+) 0 (zipWith (\i coeff -> coeff * x ** fromIntegral i) [0 :: Int ..] xs)

isRootOf :: [Double] -> Double -> Bool
isRootOf xs x
  | isNaN x || isInfinite x = False
  | abs (evalAt xs x) <= 1e-4 = True
  | otherwise = lo == 0 || hi == 0 || (lo < 0 && hi > 0) || (lo > 0 && hi < 0)
  where
    d = 1e-6 * max 1 (abs x)
    lo = evalAt xs (x - d)
    hi = evalAt xs (x + d)

check :: Int -> [Double] -> Double -> IO ()
check c xs expected = do
  let result = findZero xs
      value = evalAt xs result
  unless (isRootOf xs result) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": findZero " ++ show xs
        ++ " returned " ++ show result
        ++ ", where the polynomial is " ++ show value
        ++ "; expected a zero such as " ++ show expected
    exitFailure
