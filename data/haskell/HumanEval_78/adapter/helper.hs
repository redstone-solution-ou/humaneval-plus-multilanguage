check :: Int -> String -> Int -> IO ()
check c num expected = do
  let result = hexKey num
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
