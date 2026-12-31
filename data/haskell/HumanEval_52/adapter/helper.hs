check :: Int -> [Double] -> Double -> Bool -> IO ()
check c xs t expected = do
  let result = belowThreshold xs t
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
