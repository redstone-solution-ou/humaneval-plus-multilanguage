check :: Int -> String -> Bool -> IO ()
check c string expected = do
  let result = primeLength string
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
