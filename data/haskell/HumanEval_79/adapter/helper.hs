check :: Int -> Integer -> String -> IO ()
check c decimal expected = do
  let result = decimalToBinary decimal
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
