check :: Int -> Int -> (Int, Int) -> IO ()
check c n expected = do
  let result = evenOddPalindrome n
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
