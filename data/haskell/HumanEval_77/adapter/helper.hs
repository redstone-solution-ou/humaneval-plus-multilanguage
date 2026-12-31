check :: Int -> Integer -> Bool -> IO ()
check c a expected = do
  let result = isCube a
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
