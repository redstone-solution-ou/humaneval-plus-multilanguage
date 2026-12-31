check :: Int -> Integer -> (Int, Int) -> IO ()
check c num expected = do
  let result = evenOddCount num
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
