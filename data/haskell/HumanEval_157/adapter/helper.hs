check :: Int -> Double -> Double -> Double -> Bool -> IO ()
check n a b c expected = do
  let result = rightAngleTriangle a b c
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show n ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
