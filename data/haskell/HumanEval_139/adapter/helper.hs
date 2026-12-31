check :: Int -> Int -> Integer -> IO ()
check c n expected = do
  let result = specialFactorial n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": specialFactorial " ++ show n
        ++ " returned " ++ show result
        ++ ", expected " ++ show expected
    exitFailure
