check :: Int -> Integer -> Integer -> Integer -> IO ()
check c x y expected = do
  let result = add x y
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
