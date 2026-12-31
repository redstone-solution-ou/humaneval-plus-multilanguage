check :: Int -> [Int] -> Maybe Int -> IO ()
check c arr expected = do
  let result = prodSigns arr
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": prodSigns " ++ show arr
        ++ " returned " ++ show result
        ++ ", expected " ++ show expected
    exitFailure
